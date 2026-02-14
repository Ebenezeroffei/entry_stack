import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:peer_parcel/extensions/context_extension.dart';
import 'package:peer_parcel/extensions/widget_extension.dart';

class TermsOfService extends StatefulWidget {
  const TermsOfService({super.key});

  @override
  State<TermsOfService> createState() => _TermsOfServiceState();
}

class _TermsOfServiceState extends State<TermsOfService> {
  final privacyPolicyRecognizer = TapGestureRecognizer()
    ..onTap = () {
      print("Privacy Policy Tapped");
    };

  final termsOfServiceRecognizer = TapGestureRecognizer()
    ..onTap = () {
      print("Terms of Service Tapped");
    };
  @override
  void dispose() {
    termsOfServiceRecognizer.dispose();
    privacyPolicyRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        text: context.tr('termsOfService.s1'),
        style: context.textTheme.bodyMedium,
        children: [
          TextSpan(
            text: context.tr('termsOfService.s2'),
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.theme.colorScheme.primary,
              decoration: TextDecoration.underline,
            ),
            recognizer: termsOfServiceRecognizer,
          ),
          TextSpan(
            text: context.tr('termsOfService.s3'),
            style: context.textTheme.bodyMedium,
          ),
          TextSpan(
            text: context.tr('termsOfService.s4'),
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.theme.colorScheme.primary,
              decoration: TextDecoration.underline,
            ),
            recognizer: privacyPolicyRecognizer,
          ),
        ],
      ),
      textAlign: TextAlign.center,
    ).padY(20);
  }
}
