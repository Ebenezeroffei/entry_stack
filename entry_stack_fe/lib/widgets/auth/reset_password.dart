import 'package:entry_stack/utils/auth/auth_utils.dart';
import 'package:entry_stack/widgets/auth/auth_wrapper.dart';
import 'package:entry_stack/widgets/buttons/custom_button.dart';
import 'package:entry_stack/widgets/text_fields/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ResetPassword extends ConsumerStatefulWidget {
  const ResetPassword({super.key});

  @override
  ConsumerState<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends ConsumerState<ResetPassword> {
  final _isLoading = ValueNotifier<bool>(false);
  final _newPasswordController = TextEditingController();
  final _newPasswordConfirmationController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _isLoading.dispose();
    _newPasswordController.dispose();
    _newPasswordConfirmationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthWrapper(
      pageTitle: "Reset Password",
      pageInfo: "Enter details to reset password.",
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            CustomTextfield.password(
              controller: _newPasswordController,
              label: "New Password",
            ),
            CustomTextfield.password(
              controller: _newPasswordConfirmationController,
              label: "New Password Confirmation",
              validator: (value) => AuthUtils.passwordConfirmationValidator(
                value,
                _newPasswordController.text,
              ),
            ),
            ValueListenableBuilder(
              valueListenable: _isLoading,
              builder: (_, value, _) => value
                  ? CustomButton.loading()
                  : CustomButton.text(
                      text: "Reset Password",
                      onPressed: () => AuthUtils.resetPassword(
                        _newPasswordController.text,
                        _isLoading,
                        ref,
                        _formKey,
                        context,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
