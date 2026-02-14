import 'package:flutter_riverpod/flutter_riverpod.dart';

class OtpTokenProvider extends Notifier<String> {
  @override
  String build() {
    return '';
  }

  void setToken(String newToken) => state = newToken;
}

final providerOfOTPToken = NotifierProvider(() => OtpTokenProvider());
