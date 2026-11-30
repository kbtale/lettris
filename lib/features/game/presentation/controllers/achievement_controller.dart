import 'dart:convert';
import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/achievement.dart';

final achievementControllerProvider =
    NotifierProvider<AchievementController, AchievementProgress>(AchievementController.new);

class AchievementController extends Notifier<AchievementProgress> {
  static const _progressKey = 'achievement_progress';
  static const _lastPlayedKey = 'last_played_date';
  static const _streakKey = 'current_streak';
  static const _streakStartKey = 'streak_start_date';
  
  @override
  AchievementProgress build() {
    _loadProgress();
    return AchievementProgress.initial();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final progressJson = prefs.getString(_progressKey);
    if (progressJson != null) {
      try {
        if (ref.mounted) state = AchievementProgress.fromJson(jsonDecode(progressJson));
      } catch (_) {}
    }
    await _updateDailyStreak();
  }

  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_progressKey, jsonEncode(state.toJson()));
  }

  Future<void> _updateDailyStreak() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now().toLocal();
    final lastPlayed = prefs.getString(_lastPlayedKey);
    
    if (lastPlayed != null) {
      final lastPlayedDate = DateTime.parse(lastPlayed).toLocal();
      final difference = today.difference(lastPlayedDate).inDays;

      if (difference == 1) {

        final currentStreak = prefs.getInt(_streakKey) ?? 1;
        await prefs.setInt(_streakKey, currentStreak + 1);
        _updateProgress(AchievementType.dailyStreak, currentStreak + 1);
      } else if (difference > 1) {

        await prefs.setInt(_streakKey, 1);
        await prefs.setString(_streakStartKey, today.toIso8601String());
      }
    } else {

      await prefs.setInt(_streakKey, 1);
      await prefs.setString(_streakStartKey, today.toIso8601String());
    }


    await prefs.setString(_lastPlayedKey, today.toIso8601String());
  }

  void _updateProgress(AchievementType type, int value) {
    if (!ref.mounted) return;
    final newProgress = Map<AchievementType, int>.from(state.progress);
    newProgress[type] = value;

    final updatedAchievements = state.achievements.map((achievement) {
      if (achievement.type == type && 
          !achievement.unlocked && 
          value >= achievement.threshold) {
        return achievement.copyWith(
          unlocked: true,
          unlockedAt: DateTime.now(),
        );
      }
      return achievement;
    }).toList();

    state = state.copyWith(
      progress: newProgress,
      achievements: updatedAchievements,
    );

    _saveProgress();
  }

  void onWordFormed(String word) {
    _updateProgress(AchievementType.wordsFormed, 
      state.progress[AchievementType.wordsFormed]! + 1);


    _updateProgress(AchievementType.longWords, 
      max(state.progress[AchievementType.longWords] ?? 0, word.length));


    if (word.toUpperCase().contains(RegExp(r'[QJXZ]'))) {
      _updateProgress(AchievementType.specialWords, 
        state.progress[AchievementType.specialWords]! + 1);
    }
  }

  void onPerfectLine() {
    _updateProgress(AchievementType.perfectLines, 
      state.progress[AchievementType.perfectLines]! + 1);
  }

  void onScoreUpdate(int totalScore) {
    _updateProgress(AchievementType.totalScore, totalScore);
  }
}
