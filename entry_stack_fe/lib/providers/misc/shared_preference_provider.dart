import 'package:entry_stack/constants/theme/theme_modes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends Notifier<String> {
  @override
  String build() {
    final sharedPreferences = ref.watch(providerOfSharedPreferences);
    return sharedPreferences.getString('app_theme') ?? ThemeModes.system;
  }

  void setTheme(String mode) {
    state = mode;
  }
}

final providerOfTheme = NotifierProvider<ThemeProvider, String>(
  () => ThemeProvider(),
);

final providerOfSharedPreferences = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});
