import 'package:entry_stack/pages/auth/forgot_password_page.dart';
import 'package:entry_stack/pages/auth/login_page.dart';
import 'package:flutter/material.dart';

class RouteGenerator {
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    // Define your route handling logic here
    switch (settings.name) {
      // case '/':
      //   return goTo(const HomePageWrapper());
      case '/login':
        return goTo(const LoginPage());
      // case '/register':
      //   return goTo(const RegisterPage());
      case '/forgot-password':
        return goTo(const ForgotPasswordPage());
      // case '/settings/languages':
      //   return goTo(const LanguagesPage());
      // case '/settings/themes':
      //   return goTo(const ThemesPage());
      default:
        return unknownRoute();
    }
  }

  static Route<dynamic> unknownRoute() {
    return goTo(
      Scaffold(
        appBar: AppBar(title: const Text('Unknown Route')),
        body: const Center(child: Text('No route defined for this path')),
      ),
    );
  }

  static Route<dynamic> goTo(Widget page) {
    return MaterialPageRoute(builder: (_) => page);
  }
}
