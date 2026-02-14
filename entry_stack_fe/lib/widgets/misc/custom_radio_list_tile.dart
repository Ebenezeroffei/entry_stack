import 'package:flutter/material.dart';

class CustomRadioListTile extends StatelessWidget {
  final String title;
  final String value;
  const CustomRadioListTile({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return RadioListTile.adaptive(
      value: value,
      title: Text(title),
      contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
    );
  }
}
