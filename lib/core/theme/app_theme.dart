import 'package:material_ui/material_ui.dart';

class Palette {
  static const canvas = Color(0xFF0E1117);
  static const surface = Color(0xFF161B24);
  static const surfaceRaised = Color(0xFF1D2430);
  static const well = Color(0xFF0A0D12);
  static const line = Color(0xFF2A3241);
  static const ink = Color(0xFFE8ECF2);
  static const inkMuted = Color(0xFF9AA4B2);
  static const inkFaint = Color(0xFF6B7584);
  static const ivory = Color(0xFFF3EBDD);
  static const ivoryShade = Color(0xFFD9CDB8);
  static const tileInk = Color(0xFF1B1F27);
  static const accent = Color(0xFFF2B33D);
  static const accentInk = Color(0xFF1A1305);
  static const danger = Color(0xFFE5484D);
  static const success = Color(0xFF3FBF7F);
}

class AppTheme {
  static const _radius = 12.0;

  static ThemeData get darkTheme {
    final scheme = ColorScheme.fromSeed(
      seedColor: Palette.accent,
      brightness: Brightness.dark,
    ).copyWith(
      primary: Palette.accent,
      onPrimary: Palette.accentInk,
      surface: Palette.surface,
      onSurface: Palette.ink,
      error: Palette.danger,
      outline: Palette.line,
    );
    final base = ThemeData(useMaterial3: true, colorScheme: scheme, brightness: Brightness.dark);
    final text = base.textTheme.apply(bodyColor: Palette.ink, displayColor: Palette.ink);
    return base.copyWith(
      scaffoldBackgroundColor: Palette.canvas,
      textTheme: text.copyWith(
        displaySmall: text.displaySmall?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.5),
        headlineSmall: text.headlineSmall?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.2),
        titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        labelSmall: text.labelSmall?.copyWith(
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
          color: Palette.inkMuted,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Palette.canvas,
        foregroundColor: Palette.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: Palette.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radius),
          side: const BorderSide(color: Palette.line),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: Palette.accent,
          foregroundColor: Palette.accentInk,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_radius)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: Palette.ink,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          side: const BorderSide(color: Palette.line),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(_radius)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: Palette.accent),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: Palette.ink, minimumSize: const Size(44, 44)),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? Palette.accentInk : Palette.inkMuted,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? Palette.accent : Palette.surfaceRaised,
        ),
      ),
      sliderTheme: const SliderThemeData(
        activeTrackColor: Palette.accent,
        thumbColor: Palette.accent,
        inactiveTrackColor: Palette.line,
      ),
      dividerTheme: const DividerThemeData(color: Palette.line, space: 1),
      dialogTheme: DialogThemeData(
        backgroundColor: Palette.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Palette.well,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_radius),
          borderSide: const BorderSide(color: Palette.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_radius),
          borderSide: const BorderSide(color: Palette.line),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }
}
