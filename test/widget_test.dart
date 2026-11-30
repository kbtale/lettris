import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lettris/core/theme/app_theme.dart';
import 'package:lettris/features/main_menu/presentation/screens/main_menu_screen.dart';
import 'package:lettris/features/settings/presentation/controllers/settings_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> pumpMenu(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(child: MaterialApp(theme: AppTheme.darkTheme, home: const MainMenuScreen())),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('main menu shows entries in English', (tester) async {
    await pumpMenu(tester);
    expect(find.bySemanticsLabel('Lettris'), findsOneWidget);
    expect(find.text('How to play'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('language toggle switches menu to Spanish', (tester) async {
    await pumpMenu(tester);
    await tester.tap(find.text('ES'));
    await tester.pump();
    expect(find.text('Ajustes'), findsOneWidget);
    expect(find.text('C\u00f3mo jugar'), findsOneWidget);
    final container = ProviderScope.containerOf(tester.element(find.byType(MainMenuScreen)));
    expect(container.read(settingsControllerProvider).language, 'es');
  });
}
