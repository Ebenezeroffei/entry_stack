import 'package:entry_stack/utils/auth/auth_utils.dart';
import 'package:entry_stack/widgets/auth/auth_wrapper.dart';
import 'package:entry_stack/widgets/buttons/custom_button.dart';
import 'package:entry_stack/widgets/text_fields/custom_otp_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VerifyOTP extends ConsumerWidget {
  final _isLoading = ValueNotifier<bool>(false);
  VerifyOTP({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthWrapper(
      pageTitle: "Verify OTP",
      pageInfo: "An OTP has been sent to your email",
      child: Column(
        children: [
          CustomOTPField(
            onSubmit: (value) => AuthUtils.verifyOTP(value, _isLoading, ref),
          ),
          ValueListenableBuilder(
            valueListenable: _isLoading,
            builder: (_, value, _) => value
                ? CustomButton.loading()
                : CustomButton.text(text: "Verify OTP", onPressed: () {}),
          ),
        ],
      ),
    );
  }
}
