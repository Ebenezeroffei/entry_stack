// import 'dart:io';

import 'dart:io';

import 'package:entry_stack/extensions/extensions.dart';
import 'package:entry_stack/utils/auth/auth_utils.dart';
import 'package:entry_stack/utils/misc/validators.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextfield extends StatefulWidget {
  final TextEditingController controller;
  final String? placeholder;
  final String label;
  final String? helperText;
  final bool isRequired;
  final bool readonly;
  final TextInputType? textType;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final VoidCallback? onTapHandler;
  final bool showCloseButton;

  const CustomTextfield({
    super.key,
    required this.controller,
    required this.label,
    this.isRequired = true,
    this.readonly = false,
    this.showCloseButton = true,
    this.placeholder,
    this.helperText,
    this.textType = TextInputType.text,
    this.validator,
    this.textInputAction = TextInputAction.done,
    this.onTapHandler,
  });

  factory CustomTextfield.password({
    required TextEditingController controller,
    required String label,
    String? helperText,
    bool isRequired = true,
    TextInputAction? textInputAction,
    String? Function(String?)? validator,
  }) {
    final validatorFunction = validator ?? AuthUtils.passwordValidator;

    return CustomTextfield(
      controller: controller,
      label: label,
      placeholder: "••••••••",
      isRequired: isRequired,
      helperText: helperText,
      textInputAction: textInputAction,
      validator: validatorFunction,
      textType: TextInputType.visiblePassword,
    );
  }

  factory CustomTextfield.email({
    required String label,
    required TextEditingController controller,
    bool isRequired = true,
    TextInputAction? textInputAction,
  }) {
    return CustomTextfield(
      controller: controller,
      label: label,
      placeholder: 'default@email.com',
      isRequired: isRequired,
      validator: (value) => Validators.emailValidator(value, isRequired),
      textType: TextInputType.emailAddress,
    );
  }

  factory CustomTextfield.date({
    required String label,
    required TextEditingController controller,
    required BuildContext context,
    isRequired = true,
  }) {
    return CustomTextfield(
      controller: controller,
      label: label,
      placeholder: "2026-01-01",
      showCloseButton: false,
      isRequired: isRequired,
      readonly: true,
      textType: TextInputType.datetime,
      onTapHandler: () async {
        DateTime? pickedDate;
        if (Platform.isAndroid) {
          pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
          );
        } else {
          pickedDate = await showCupertinoModalPopup(
            context: context,
            builder: (_) => Container(
              height: 250,
              color: CupertinoColors.systemBackground.resolveFrom(context),
              child: Column(
                children: [
                  // Close button / Done button
                  CupertinoButton(
                    child: const Text('Done'),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  // The actual picker
                  Expanded(
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode
                          .date, // Try .dateAndTime or .time
                      initialDateTime: controller.text.isNotEmpty
                          ? DateTime.parse(controller.text)
                          : DateTime.now(),
                      minimumDate: DateTime(1900),
                      maximumDate: DateTime.now(),
                      onDateTimeChanged: (DateTime newDate) {
                        // Update your state here
                        String formattedDate =
                            "${newDate.year}-${newDate.month.toString().padLeft(2, '0')}-${newDate.day.toString().padLeft(2, '0')}";
                        controller.text = formattedDate;
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (pickedDate != null) {
          // Format the date (e.g., YYYY-MM-DD)
          String formattedDate =
              "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
          controller.text = formattedDate;
        }
      },
      validator: (value) => Validators.dateValidator(value, isRequired),
    );
  }

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  bool _hasText = false;
  bool _showPassword = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() {
      if (mounted) setState(() => _hasText = widget.controller.text.isNotEmpty);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Modern Label Style
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: RichText(
            text: TextSpan(
              text: widget.label,
              style: context.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface.withAlpha(204),
                letterSpacing: 0.2,
              ),
              children: [
                if (widget.isRequired)
                  const TextSpan(
                    text: " *",
                    style: TextStyle(color: Colors.redAccent),
                  ),
              ],
            ),
          ),
        ),

        TextFormField(
          focusNode: _focusNode,
          controller: widget.controller,
          readOnly: widget.readonly,
          keyboardType: widget.textType,
          textInputAction: widget.textInputAction,
          autovalidateMode: AutovalidateMode.onUnfocus,
          obscureText:
              widget.textType == TextInputType.visiblePassword &&
              !_showPassword,
          validator: widget.validator,
          onTap: widget.onTapHandler,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: colorScheme.surfaceContainerHighest.withAlpha(
              77,
            ), // Soft background
            hintText: widget.placeholder,
            hintStyle: TextStyle(color: colorScheme.onSurface.withAlpha(102)),
            helperText: widget.helperText,

            // Refined Suffix Logic
            suffixIcon: _buildSuffixIcons(colorScheme),

            // Modern Border: No heavy lines, just soft edges
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: colorScheme.outline.withAlpha(51)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: colorScheme.primary, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.redAccent, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 18,
              horizontal: 16,
            ),
          ),
        ),
      ],
    ).padT(20);
  }

  Widget _buildSuffixIcons(ColorScheme colorScheme) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.showCloseButton && _hasText && !widget.readonly)
          IconButton(
            icon: const Icon(Icons.cancel, size: 20),
            color: colorScheme.onSurface.withAlpha(102),
            onPressed: () => widget.controller.clear(),
          ),
        if (widget.textType == TextInputType.visiblePassword)
          IconButton(
            icon: Icon(
              _showPassword
                  ? CupertinoIcons.eye_slash_fill
                  : CupertinoIcons.eye_fill,
              size: 20,
            ),
            color: colorScheme.primary,
            onPressed: () => setState(() => _showPassword = !_showPassword),
          ),
      ],
    );
  }
}
