import 'package:entry_stack/providers/misc/shared_preference_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsUtils {
  static changeAppTheme(String themeMode, WidgetRef ref) async {
    final perfs = await SharedPreferences.getInstance();
    perfs.setString('app_theme', themeMode);
    ref.watch(providerOfTheme.notifier).setTheme(themeMode);
  }
}
