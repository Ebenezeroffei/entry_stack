import 'package:entry_stack/main.dart';
import 'package:flutter/material.dart';

class Toast {
  static void show({
    required String text,
    required Color backgroundColor,
    Color foregroundColor = Colors.white,
    IconData? icon,
  }) {
    snackbarKey.currentState?.removeCurrentSnackBar();

    snackbarKey.currentState?.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: foregroundColor, size: 20),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: foregroundColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: backgroundColor,
        elevation: 1,
        showCloseIcon: true,
        behavior: SnackBarBehavior.floating, // Makes it look modern
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(15),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // SUCCESS: Uses your brand Teal
  static void success({required String text}) => Toast.show(
    text: text,
    backgroundColor: const Color(0xFF1CB5B5),
    icon: Icons.check_circle_outline,
  );

  // ERROR: Standard red
  static void error({required String text}) => Toast.show(
    text: text,
    backgroundColor: const Color(0xFFE53E3E),
    icon: Icons.error_outline,
  );

  // WARNING: Amber/Gold
  static void warning({required String text}) => Toast.show(
    text: text,
    backgroundColor: const Color(0xFFDD6B20),
    icon: Icons.warning_amber_rounded,
  );

  // INFO: Deep Navy from your logo
  static void info({required String text}) => Toast.show(
    text: text,
    backgroundColor: const Color(0xFF102A43),
    icon: Icons.info_outline,
  );
}
