import 'package:flutter/material.dart';
import 'package:project_tracker/authentication/presentation/reset_password_view_model.dart';

import '../../../../common/custom_button.dart';
import '../../../../common/custom_linked_text.dart';
import '../../../../common/custom_text_field.dart';
import '../../../../utils/validators.dart';

class ResetPasswordView extends StatefulWidget {
  final Function(String)? onPageChange;

  const ResetPasswordView({super.key, this.onPageChange});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  late final ResetPasswordViewModel vm;

  @override
  void initState() {
    super.initState();
    vm = ResetPasswordViewModel();
    if (widget.onPageChange != null) {
      vm.setPageChangeCallback(widget.onPageChange!);
    }
  }

  @override
  void dispose() {
    vm.disposeControllers();
    super.dispose();
  }

  Widget _buildButton({
    required String text,
    required VoidCallback onPressed,
    required ThemeData theme,
  }) {
    final golden = theme.colorScheme.secondary;
    final nightBlue = theme.primaryColor;

    return CustomButton(
      buttonWidth: double.infinity,
      buttonHeight: 50,
      text: text,
      textStyle: TextStyle(
        color: theme.brightness == Brightness.light
            ? nightBlue
            : Colors.white,
        fontWeight: FontWeight.bold,
      ),
      onPressed: onPressed,
      backgroundColor: golden,
      hoverBackgroundColor: golden.withValues(alpha: 0.2),
      textColor: nightBlue,
      hoverTextColor: golden,
      borderColor: golden,
    );
  }

  Widget _buildEmailStep(ThemeData theme) => Column(
    children: [
      CustomTextField(
        label: "Email",
        hint: "Enter your email",
        controller: vm.emailController,
        focusNode: vm.emailFocus,
        validator: Validators.validateEmail,
        errorNotifier: vm.emailErrorNotifier,
      ),
      const SizedBox(height: 20),
      _buildButton(text: "Send Code", onPressed: vm.sendCode, theme: theme),
    ],
  );

  Widget _buildCodeStep(ThemeData theme) => Column(
    children: [
      CustomTextField(
        label: "Verification Code",
        hint: "6-digit code",
        controller: vm.codeController,
        focusNode: vm.codeFocus,
        validator: Validators.validateCode,
        errorNotifier: vm.codeErrorNotifier,
        digitsOnly: true,
        maxDigits: 6,
      ),
      const SizedBox(height: 20),
      _buildButton(text: "Verify Code", onPressed: vm.verifyCode, theme: theme),
    ],
  );

  Widget _buildPasswordStep(ThemeData theme) => Column(
    children: [
      CustomTextField(
        label: "New Password",
        hint: "Enter Your New password",
        controller: vm.passwordController,
        focusNode: vm.passwordFocus,
        isPassword: true,
        visibilityNotifier: vm.isPasswordVisible,
        validator: Validators.validatePassword,
        errorNotifier: vm.passwordErrorNotifier,
      ),
      const SizedBox(height: 20),
      CustomTextField(
        label: 'Confirm Password',
        hint: 'Re-enter your password',
        controller: vm.confirmPasswordController,
        focusNode: vm.confirmPasswordFocus,
        isPassword: true,
        visibilityNotifier: vm.isConfirmPasswordVisible,
        validator: (value) =>
            Validators.validateConfirmPassword(value, vm.passwordController.text),
        errorNotifier: vm.confirmPasswordErrorNotifier,
      ),
      const SizedBox(height: 20),
      _buildButton(text: "Change Password", onPressed: vm.changePassword, theme: theme),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final golden = theme.colorScheme.secondary;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: AnimatedBuilder(
        animation: vm,
        builder: (context, _) {
          return SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 80.0),
                  padding: const EdgeInsets.all(40.0),
                  decoration: BoxDecoration(
                    color: theme.brightness == Brightness.light
                        ? Colors.white
                        : theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withAlpha(50),
                        blurRadius: 4,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Reset Password",
                        style: theme.textTheme.displayLarge,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        vm.hintText,
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 30),

                      if (vm.isEmailStepVisible) _buildEmailStep(theme),
                      if (vm.isCodeStepVisible) _buildCodeStep(theme),
                      if (vm.isPasswordStepVisible) _buildPasswordStep(theme),

                      const SizedBox(height: 20),
                      Center(
                        child: CustomLinkedText(
                          normalText: 'Remembered your password?',
                          linkText: 'Log In',
                          onTap: vm.goToLogin,
                          isHovered: vm.isLoginHovered,
                          onHoverChange: vm.toggleLoginHover,
                          linkColor: golden,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
