import 'package:entry_stack/extensions/widget_extension.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;

  const CustomButton({super.key, required this.onPressed, required this.child});

  CustomButton.text({
    super.key,
    required String text,
    required VoidCallback this.onPressed,
  }) : child = Text(text, textAlign: TextAlign.center);

  const CustomButton.loading({super.key})
    : onPressed = null,
      child = const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
      );

  @override
  Widget build(BuildContext context) {
    return FilledButton(onPressed: onPressed, child: child).padY(30);
  }
}
