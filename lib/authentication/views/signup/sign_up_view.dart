import 'package:flutter/material.dart';
import 'package:project_tracker/authentication/presentation/sign_up_view_model.dart';
import 'package:project_tracker/common/custom_linked_text.dart';
import '../../../common/custom_button.dart';
import '../../../common/custom_text_field.dart';
import '../../../services/api_client.dart';
import '../../../utils/validators.dart';
import '../../api/auth_api_service.dart';
import '../../data/auth_repository_impl.dart';

class SignUpView extends StatefulWidget {
  final void Function(String page)? onPageChange;

  const SignUpView({super.key, this.onPageChange});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  late final SignUpViewModel vm;

  @override
  void initState() {
    super.initState();

    final apiClient = ApiClient();
    final api = AuthApiService(apiClient);
    final repo = AuthRepositoryImpl(api);

    vm = SignUpViewModel(repo);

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
    final golden = theme.colorScheme.secondary;
    final nightBlue = theme.primaryColor;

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
                        'Sign Up',
                        style: theme.textTheme.displayLarge,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Join over 4 million others learning cyber security.',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 30),

                      // Username field
                      CustomTextField(
                        label: 'User Name',
                        hint: 'Enter your user name',
                        controller: vm.userNameController,
                        focusNode: vm.userNameFocus,
                        validator: Validators.validateUserName,
                        errorNotifier: vm.userNameErrorNotifier,
                      ),
                      const SizedBox(height: 20),

                      // Email field
                      CustomTextField(
                        label: "Email",
                        hint: "Enter your email",
                        controller: vm.emailController,
                        focusNode: vm.emailFocus,
                        validator: Validators.validateEmail,
                        errorNotifier: vm.emailErrorNotifier,
                      ),
                      const SizedBox(height: 20),

                      // Password field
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

                      // Confirm password field
                      CustomTextField(
                        label: 'Confirm Password',
                        hint: 'Re-enter your password',
                        controller: vm.confirmPasswordController,
                        focusNode: vm.confirmPasswordFocus,
                        isPassword: true,
                        visibilityNotifier: vm.isConfirmPasswordVisible,
                        validator: (value) => Validators.validateConfirmPassword(
                          value,
                          vm.passwordController.text,
                        ),
                        errorNotifier: vm.confirmPasswordErrorNotifier,
                      ),
                      const SizedBox(height: 20),

                      // Create account button
                      CustomButton(
                        buttonWidth: double.infinity,
                        buttonHeight: 50,
                        text: "Create Account",
                        textStyle: TextStyle(
                          color: theme.brightness == Brightness.light
                              ? nightBlue
                              : Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                        onPressed: vm.createAccount,
                        backgroundColor: golden,
                        hoverBackgroundColor: golden.withValues(alpha: 0.2),
                        textColor: nightBlue,
                        hoverTextColor: golden,
                        borderColor: golden,
                      ),
                      const SizedBox(height: 40),

                      // Terms and login links
                      Center(
                        child: Column(
                          children: [
                            CustomLinkedText(
                              normalText: 'By signing up, you are agreeing to our',
                              linkText: 'Terms and Conditions.',
                              onTap: vm.goToDashboard,
                              isHovered: vm.isTermsHovered,
                              onHoverChange: vm.toggleTermsHover,
                            ),
                            CustomLinkedText(
                              normalText: 'Already have an account?',
                              linkText: 'Log In.',
                              onTap: vm.goToLogin,
                              isHovered: vm.isLoginHovered,
                              onHoverChange: vm.toggleLoginHover,
                            ),
                          ],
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
