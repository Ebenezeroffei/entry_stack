import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:entry_stack/constants/misc/endpoints.dart';
import 'package:entry_stack/network/dio_options.dart';
import 'package:entry_stack/providers/auth/forgot_password_flow_provider.dart';
import 'package:entry_stack/utils/misc/misc_utils.dart';
import 'package:entry_stack/utils/misc/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthUtils {
  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "This field is required";
    }
    if (value.length < 8) {
      return "Password should be at least 6 characters long";
    }
    return null;
  }

  static String? passwordConfirmationValidator(String? value, String password) {
    if (value == null || value.isEmpty) {
      return "This field is required";
    }
    if (value != password) {
      return "Both passwords must be the same";
    }
    return null;
  }

  static Future<void> login(
    String email,
    String password,
    BuildContext context,
    ValueNotifier<bool> isLoading,
    GlobalKey<FormState> formKey,
    WidgetRef ref,
  ) async {
    if (formKey.currentState!.validate()) {
      isLoading.value = true;
      try {
        final prefs = await SharedPreferences.getInstance();
        final navigator = Navigator.of(context);
        final data = {'email': email, 'password': password};
        final headers = await MiscUtils.generateHeaders();
        final res = await authApi.post(
          AuthEndpoints.login,
          data: data,
          options: Options(headers: headers),
        );
        Toast.success(text: "Login successfully.");
        final jsonData = res.data;
        final exp = DateTime.now()
            .add(Duration(days: 1))
            .millisecondsSinceEpoch;
        prefs.setString('user', jsonEncode(jsonData['user']));
        prefs.setInt('exp', exp);
        final secureStorage = FlutterSecureStorage();
        await secureStorage.write(key: 'token', value: jsonData['access']);
        // ref
        //     .read(providerOfAuthState.notifier)
        //     .login(UserEntity.fromJson(jsonData['user']));
        if (!context.mounted) return;
        navigator.pushReplacementNamed('/');
      } on Exception catch (err) {
        MiscUtils.evaluateError(err);
      } finally {
        isLoading.value = false;
      }
    }
  }

  static Future<void> requestPasswordReset(
    String email,
    ValueNotifier<bool> isButtonLoading,
    WidgetRef ref,
    GlobalKey<FormState> formState,
  ) async {
    if (formState.currentState!.validate()) {
      ref
          .read(providerOfForgotPasswordFlow.notifier)
          .setFlow(ForgotPasswordFlow.verifyOTP);
    }
  }

  static Future<void> verifyOTP(
    String otp,
    ValueNotifier<bool> isButtonLoading,
    WidgetRef ref,
  ) async {
    // ref.read(providerOfOTPToken.notifier).setToken(newToken);
    ref
        .read(providerOfForgotPasswordFlow.notifier)
        .setFlow(ForgotPasswordFlow.resetPassword);
  }

  static Future<void> resetPassword(
    String newPassword,
    ValueNotifier<bool> isButtonLoading,
    WidgetRef ref,
    GlobalKey<FormState> formState,
    BuildContext context,
  ) async {
    if (formState.currentState!.validate()) {
      ref
          .read(providerOfForgotPasswordFlow.notifier)
          .setFlow(ForgotPasswordFlow.verifyOTP);
      if (!context.mounted) return;
      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
    }
  }

  static Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final secureStorage = FlutterSecureStorage();
    prefs.remove('user');
    prefs.remove('exp');
    await secureStorage.deleteAll();
    if (!context.mounted) return;
    final navigator = Navigator.of(context, rootNavigator: true);
    await navigator.pushNamedAndRemoveUntil('/get-started', (route) => false);
  }
}
