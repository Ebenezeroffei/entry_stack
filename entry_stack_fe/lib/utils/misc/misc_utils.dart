import 'dart:async';

import 'package:dio/dio.dart';
import 'package:entry_stack/constants/misc/endpoints.dart';
import 'package:entry_stack/entities/misc/error.dart';
import 'package:entry_stack/network/dio_options.dart';
import 'package:entry_stack/providers/auth/otp_token_provider.dart';
import 'package:entry_stack/utils/misc/toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class MiscUtils {
  static Future<Map<String, String>> generateHeaders() async {
    final headers = {};
    final secureStorage = await FlutterSecureStorage();
    final token = await secureStorage.read(key: 'token');
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    return Future.value(headers as Future<Map<String, String>>);
  }

  static void evaluateError(Exception err, {bool throwException = false}) {
    if (err is DioException) {
      final errorResponseData = err.response?.data;
      final errorObj = CustomError.fromJson(errorResponseData);
      final errors = errorObj.errors;
      final List<String> errorMessages = [];
      MiscUtils.breakDownError(errors, errorMessages, throwException);
    }
  }

  static void breakDownError(
    Map<String, dynamic> errors,
    List<String> errorMessages,
    bool throwException,
  ) {
    if (errors.containsKey('detail')) {
      throwException
          ? errorMessages.add(errors['detail'])
          : Toast.error(text: errors['detail']);
    } else {
      errors.forEach((key, value) {
        if (value is String) {
          throwException
              ? errorMessages.add("$key: $value")
              : Toast.error(text: "$key: $value");
        } else {
          MiscUtils.breakDownError(value, errorMessages, throwException);
        }
      });
    }
  }

  static Future<void> resendOTP(
    ValueNotifier<int> timeLeftToResendOTP,
    int countDownTimer,
    WidgetRef ref,
    String email,
  ) async {
    try {
      final token = ref.watch(providerOfOTPToken);
      if (token.isNotEmpty) {
        timeLeftToResendOTP.value = countDownTimer;
        final data = {'email': email};
        final headers = await MiscUtils.generateHeaders();
        headers['Authorization'] = "Bearer $token";
        final res = await authApi.post(
          AuthEndpoints.requestPasswordReset,
          data: data,
          options: Options(headers: headers),
        );
        final newToken = res.data['token'];
        ref.read(providerOfOTPToken.notifier).setToken(newToken);
        Toast.success(text: "OTP sent successfully");
      } else {
        Toast.warning(text: "resendOTPTokenNotFound");
      }
    } on Exception catch (err) {
      MiscUtils.evaluateError(err);
    }
  }

  static Future<void> launchBrowser(String url) async {
    final Uri uri = Uri.parse(url);
    final launchSuccessful = !await launchUrl(
      uri,
      mode: LaunchMode
          .externalApplication, // Opens in default browser (Chrome/Safari)
    );
    // Check if the device is capable of opening the link
    if (!launchSuccessful) {
      // Use your custom Toast to notify the user of an error
      Toast.error(text: "Could not launch the browser.");
    }
  }
}
