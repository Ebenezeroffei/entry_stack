import 'package:entry_stack/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final Widget? trailing;
  final Widget? leading;
  final String title;
  final String? subTitle;
  final VoidCallback? onTapHandler;
  final Color? textFg;
  const CustomListTile({
    super.key,
    this.trailing,
    this.leading,
    required this.title,
    this.subTitle,
    this.onTapHandler,
    this.textFg,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: context.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: textFg,
        ),
      ),
      subtitle: subTitle != null ? Text(subTitle!) : null,
      contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 20),
      leading: leading,
      onTap: onTapHandler,
      trailing: trailing,
    );
  }
}
