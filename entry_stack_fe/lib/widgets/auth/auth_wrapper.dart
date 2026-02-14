import 'package:entry_stack/extensions/widget_extension.dart';
import 'package:entry_stack/utils/misc/misc_utils.dart';
import 'package:flutter/material.dart';
import 'package:entry_stack/extensions/context_extension.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AuthWrapper extends StatelessWidget {
  final Widget child;
  final String pageTitle;
  final String pageInfo;

  const AuthWrapper({
    super.key,
    required this.child,
    required this.pageTitle,
    required this.pageInfo,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),

              // Logo or Brand Icon
              Center(
                child: Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withAlpha(26),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    Icons
                        .layers_rounded, // Replace with your EntryStack logo asset
                    size: 40,
                    color: colorScheme.primary,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Welcome Text
              Text(
                pageTitle,
                style: context.textTheme.displayLarge?.copyWith(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                pageInfo,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurface.withAlpha(153),
                ),
              ),

              const SizedBox(height: 32),
              child,
              const SizedBox(height: 40),
              Text.rich(
                textAlign: TextAlign.center,
                TextSpan(
                  text: "Powered By",
                  children: [
                    WidgetSpan(
                      child: GestureDetector(
                        onTap: () => MiscUtils.launchBrowser(
                          dotenv.get('HARNESS_IQ_URL'),
                        ),
                        child: Text(
                          " HarnessIQ",
                          style: TextStyle(
                            color: Colors.purple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ).alignCenter(),
            ],
          ),
        ),
      ),
    );
  }
}
