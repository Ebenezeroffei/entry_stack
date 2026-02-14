import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ForgotPasswordFlow { enterEmail, verifyOTP, resetPassword }

class ForgotPasswordFlowProvider extends Notifier<ForgotPasswordFlow> {
  @override
  ForgotPasswordFlow build() {
    return ForgotPasswordFlow.enterEmail;
  }

  ForgotPasswordFlow setFlow(ForgotPasswordFlow flow) => state = flow;
  ForgotPasswordFlow resetFlow() => state = ForgotPasswordFlow.enterEmail;
}

final providerOfForgotPasswordFlow =
    NotifierProvider<ForgotPasswordFlowProvider, ForgotPasswordFlow>(
      () => ForgotPasswordFlowProvider(),
    );
