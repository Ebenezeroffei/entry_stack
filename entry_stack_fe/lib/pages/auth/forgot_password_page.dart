import 'package:entry_stack/providers/auth/forgot_password_flow_provider.dart';
import 'package:entry_stack/widgets/auth/request_password_reset.dart';
import 'package:entry_stack/widgets/auth/reset_password.dart';
import 'package:entry_stack/widgets/auth/verify_otp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ForgotPasswordPage extends ConsumerWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final forgotPasswordFlow = ref.watch(providerOfForgotPasswordFlow);

    switch (forgotPasswordFlow) {
      case ForgotPasswordFlow.resetPassword:
        return ResetPassword();
      case ForgotPasswordFlow.verifyOTP:
        return VerifyOTP();
      default:
        return RequestPasswordReset();
    }
  }
}
