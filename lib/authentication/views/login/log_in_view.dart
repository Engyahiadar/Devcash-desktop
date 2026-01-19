import 'package:flutter/material.dart';
import '../../../common/custom_button.dart';
import '../../../common/custom_linked_text.dart';
import '../../../common/custom_text_field.dart';
import '../../../themes/theme.dart';
import '../../../utils/validators.dart';
import '../../presentation/log_in_view_model.dart';

class LogInView extends StatefulWidget {
  final void Function(String page)? onPageChange;

  const LogInView({super.key, this.onPageChange});

  @override
  State<LogInView> createState() => _LogInViewState();
}

class _LogInViewState extends State<LogInView> {
  late final LoginViewModel vm;

  @override
  void initState() {
    super.initState();
    vm = LoginViewModel();
    if (widget.onPageChange != null) {
      vm.setPageChangeCallback(widget.onPageChange!);
    }
  }

  @override
  void dispose() {
    vm.disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
                    color: theme.cardColor,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(20),
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back!',
                        style: theme.textTheme.displayLarge,
                      ),

                      const SizedBox(height: 10),

                      Text(
                        'Log in to your account.',
                        style: theme.textTheme.titleLarge,
                      ),

                      const SizedBox(height: 30),

                      CustomTextField(
                        label: "Email",
                        hint: "Enter your email",
                        controller: vm.emailController,
                        focusNode: vm.emailFocus,
                        validator: Validators.validateEmail,
                        errorNotifier: vm.emailErrorNotifier,
                      ),

                      const SizedBox(height: 20),

                      CustomTextField(
                        label: "Password",
                        hint: "Enter password",
                        controller: vm.passwordController,
                        focusNode: vm.passwordFocus,
                        isPassword: true,
                        visibilityNotifier: vm.isPasswordVisible,
                        validator: Validators.validatePassword,
                        errorNotifier: vm.passwordErrorNotifier,
                      ),

                      const SizedBox(height: 20),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: CustomLinkedText(
                          normalText: "",
                          linkText: "Forget your password?",
                          onTap: vm.goToResetPassword,
                          isHovered: vm.isForgetHovered,
                          onHoverChange: vm.toggleForgetHover,
                          normalStyle: theme.textTheme.bodyLarge,
                          linkStyle: theme.textTheme.bodyLarge?.copyWith(
                            color: AppColors.golden,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      CustomButton(
                        buttonWidth: double.infinity,
                        buttonHeight: 50,
                        text: "Log in",
                        textStyle: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                        onPressed: vm.login,
                        backgroundColor: AppColors.golden,
                        hoverBackgroundColor:
                        AppColors.golden.withValues(alpha: 0.2),
                        textColor: AppColors.nightBlue,
                        hoverTextColor: AppColors.golden,
                        borderColor: AppColors.golden,
                      ),

                      const SizedBox(height: 20),

                      Center(
                        child: CustomLinkedText(
                          normalText: "Don't have an account? ",
                          linkText: "Sign Up.",
                          onTap: vm.goToSignup,
                          isHovered: vm.isSignUpHovered,
                          onHoverChange: vm.toggleSignUpHover,
                          normalStyle: theme.textTheme.bodyLarge,
                          linkStyle: theme.textTheme.bodyLarge?.copyWith(
                            color: AppColors.golden,
                            decoration: TextDecoration.underline,
                          ),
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
