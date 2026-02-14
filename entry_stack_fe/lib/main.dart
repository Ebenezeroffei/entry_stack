import 'package:entry_stack/constants/theme/theme_modes.dart';
import 'package:entry_stack/providers/misc/shared_preference_provider.dart';
import 'package:entry_stack/routes/routes.dart';
import 'package:entry_stack/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GlobalKey<ScaffoldMessengerState> snackbarKey =
    GlobalKey<ScaffoldMessengerState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [providerOfSharedPreferences.overrideWithValue(prefs)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentThemeMode = ref.watch(providerOfTheme);
    final themeModes = {
      ThemeModes.customDarkTheme: ThemeMode.dark,
      ThemeModes.customLightTheme: ThemeMode.light,
      ThemeModes.system: ThemeMode.system,
    };

    return MaterialApp(
      title: dotenv.get('APP_NAME', fallback: 'Entry Stack'),
      scaffoldMessengerKey: snackbarKey,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeModes[currentThemeMode],
      onGenerateRoute: RouteGenerator.generateRoute,
      initialRoute: '/login',
      debugShowCheckedModeBanner: dotenv.getBool('DEBUG', fallback: true),
    );
  }
}
