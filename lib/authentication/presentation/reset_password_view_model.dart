import 'package:flutter/material.dart';
import '../../../utils/validators.dart';

class ResetPasswordViewModel extends ChangeNotifier {
  // Controllers
  final emailController = TextEditingController();
  final codeController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Focus nodes
  final emailFocus = FocusNode();
  final codeFocus = FocusNode();
  final passwordFocus = FocusNode();
  final confirmPasswordFocus = FocusNode();

  // Hover states
  bool isLoginHovered = false;

  // Password visibility
  final isPasswordVisible = ValueNotifier(false);
  final isConfirmPasswordVisible = ValueNotifier(false);

  // Error strings
  String? emailError;
  String? codeError;
  String? passwordError;
  String? confirmPasswordError;
  String hintText = "Enter your email to reset your password.";

  // ValueNotifiers for real-time error updates
  final codeErrorNotifier = ValueNotifier<String?>(null);
  final emailErrorNotifier = ValueNotifier<String?>(null);
  final passwordErrorNotifier = ValueNotifier<String?>(null);
  final confirmPasswordErrorNotifier = ValueNotifier<String?>(null);

  // Fields Visibility
  bool isEmailStepVisible = true;
  bool isCodeStepVisible = false;
  bool isPasswordStepVisible = false;

  // Navigation callback (set from PersistentLayout)
  Function(String)? _pageChangeCallback;

  // Set navigation callback
  void setPageChangeCallback(Function(String) callback) => _pageChangeCallback = callback;

  // Toggle hover states
  void toggleLoginHover(bool hover) {
    isLoginHovered = hover;
    notifyListeners();
  }

  // Toggle hover states
  void togglePasswordVisibility() => isPasswordVisible.value = !isPasswordVisible.value;
  void toggleConfirmPasswordVisibility() => isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  // Navigation methods
  void goToLogin() => _pageChangeCallback?.call('login');

  // Manage Fields states
  void sendCode() {
    emailErrorNotifier.value = Validators.validateEmail(emailController.text.trim());

    if (emailErrorNotifier.value == null) {
    isEmailStepVisible = false;
    isCodeStepVisible = true;
    hintText = "Enter the 6-digit code sent to your email.";
    notifyListeners();
    }
  }

  void verifyCode() {
    codeErrorNotifier.value = Validators.validateCode(codeController.text.trim());

    if (codeErrorNotifier.value == null) {
      isCodeStepVisible = false;
      isPasswordStepVisible = true;
      hintText = "Enter your new password for your account.";
      notifyListeners();
    }
  }

  // Validation and password Changes
  void changePassword() {
    passwordErrorNotifier.value = Validators.validatePassword(passwordController.text);
    confirmPasswordErrorNotifier.value = Validators.validateConfirmPassword(confirmPasswordController.text, passwordController.text);

    final allValid = [
      passwordErrorNotifier.value,
      confirmPasswordErrorNotifier.value
    ].every((error) => error == null);

    if (!allValid) return;
    goToLogin();
  }

  void disposeControllers() {
    emailController.dispose();
    codeController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    isPasswordVisible.dispose();
    isConfirmPasswordVisible.dispose();

    emailFocus.dispose();
    codeFocus.dispose();
    passwordFocus.dispose();
    confirmPasswordFocus.dispose();
  }
}
