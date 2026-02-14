import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomOTPField extends StatelessWidget {
  final int numberOfFields;
  final Function(String)? onSubmit;

  const CustomOTPField({
    super.key,
    this.numberOfFields = 6, // 4 is often better for UX, but kept flexible
    this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 25),
      child: OtpTextField(
        numberOfFields: numberOfFields,
        // Match the brand Teal
        focusedBorderColor: colorScheme.primary,
        // Soften the un-focused border to match your other fields
        enabledBorderColor: colorScheme.outline.withAlpha(51),
        disabledBorderColor: colorScheme.outline.withAlpha(26),

        showFieldAsBox: true,
        // Match the 12px modern radius
        borderRadius: BorderRadius.circular(12),
        borderWidth: 2,

        // Match the surface fill from CustomTextfield
        fillColor: colorScheme.surfaceContainerHighest.withAlpha(77),
        filled: true,

        // Typography matching
        textStyle: GoogleFonts.inter(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: colorScheme.onSurface,
        ),

        contentPadding: const EdgeInsets.symmetric(vertical: 18.0),

        onSubmit: onSubmit,
        margin: const EdgeInsets.symmetric(horizontal: 6),
        fieldWidth: 45, // Slightly wider for better finger-tap targets

        inputFormatters: [
          FilteringTextInputFormatter
              .digitsOnly, // Cleaner way to say RegExp(r'[0-9]')
        ],
      ),
    );
  }
}
