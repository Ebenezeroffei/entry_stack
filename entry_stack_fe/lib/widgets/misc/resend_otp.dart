import 'dart:async';
import 'package:entry_stack/extensions/context_extension.dart';
import 'package:entry_stack/utils/misc/misc_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ResendOTP extends ConsumerStatefulWidget {
  final String purpose;
  final int countDownTimer;
  const ResendOTP({
    super.key,
    required this.countDownTimer,
    required this.purpose,
  });

  @override
  ConsumerState<ResendOTP> createState() => _ResendOTPState();
}

class _ResendOTPState extends ConsumerState<ResendOTP> {
  late ValueNotifier<int> _timeLeftToResendOTP;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timeLeftToResendOTP = ValueNotifier<int>(widget.countDownTimer);
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_timeLeftToResendOTP.value > 0) {
        _timeLeftToResendOTP.value -= 1;
      }
    });
  }

  @override
  void dispose() {
    _timeLeftToResendOTP.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _timeLeftToResendOTP,
      builder: (_, value, __) => value == 0
          ? Text.rich(
              TextSpan(
                text: "Didn't receive OTP?",
                children: [
                  WidgetSpan(
                    child: GestureDetector(
                      onTap: () => MiscUtils.resendOTP(
                        _timeLeftToResendOTP,
                        widget.countDownTimer,
                        ref,
                        widget.purpose,
                      ),
                      child: Text(
                        " ${"Resend OTP"}",
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: context.colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              style: context.textTheme.bodyLarge,
            )
          : Text.rich(
              TextSpan(
                text: "Resend OTP in",
                children: [
                  TextSpan(
                    text: " ${value}s",
                    style: context.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              style: context.textTheme.bodyLarge,
            ),
    );
  }
}
