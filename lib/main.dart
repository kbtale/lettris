import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'features/main_menu/presentation/screens/main_menu_screen.dart';
import 'features/settings/presentation/controllers/settings_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: LettrisApp()));
}

class LettrisApp extends ConsumerWidget {
  const LettrisApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(settingsControllerProvider.select((s) => s.language));
    return MaterialApp(
      title: 'Lettris',
      theme: AppTheme.darkTheme,
      home: const MainMenuScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
