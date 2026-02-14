import 'package:entry_stack/utils/auth/auth_utils.dart';
import 'package:entry_stack/widgets/auth/auth_wrapper.dart';
import 'package:entry_stack/widgets/buttons/custom_button.dart';
import 'package:entry_stack/widgets/text_fields/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RequestPasswordReset extends ConsumerStatefulWidget {
  const RequestPasswordReset({super.key});

  @override
  ConsumerState<RequestPasswordReset> createState() =>
      _RequestPasswordResetState();
}

class _RequestPasswordResetState extends ConsumerState<RequestPasswordReset> {
  final _emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final _isLoading = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _emailController.dispose();
    _isLoading.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthWrapper(
      pageInfo: "Complete steps to reset your password",
      pageTitle: "Forgot Password",
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            CustomTextfield.email(label: "Email", controller: _emailController),
            ValueListenableBuilder(
              valueListenable: _isLoading,
              builder: (_, value, _) => value
                  ? CustomButton.loading()
                  : CustomButton.text(
                      text: "Forgot Password",
                      onPressed: () => AuthUtils.requestPasswordReset(
                        _emailController.text,
                        _isLoading,
                        ref,
                        _formKey,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
