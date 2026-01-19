import 'package:flutter/material.dart';
import '../../utils/validators.dart';
import '../auth_view_model.dart';
import '../models/auth/user_model.dart';
import 'auth_repository.dart';

class SignUpViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;
  SignUpViewModel(this._authRepository);

  // Controllers
  final userNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Focus nodes
  final userNameFocus = FocusNode();
  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();
  final confirmPasswordFocus = FocusNode();

  // Hover states
  bool isTermsHovered = false;
  bool isLoginHovered = false;

  // Password visibility
  final isPasswordVisible = ValueNotifier(false);
  final isConfirmPasswordVisible = ValueNotifier(false);

  // Error strings
  final userNameErrorNotifier = ValueNotifier<String?>(null);
  final emailErrorNotifier = ValueNotifier<String?>(null);
  final passwordErrorNotifier = ValueNotifier<String?>(null);
  final confirmPasswordErrorNotifier = ValueNotifier<String?>(null);

  // Loading + error messages
  bool isLoading = false;
  String? serverError;

  // Navigation callback
  Function(String)? _pageChangeCallback;
  void setPageChangeCallback(Function(String) callback) => _pageChangeCallback = callback;

  void toggleTermsHover(bool hover) { isTermsHovered = hover; notifyListeners(); }
  void toggleLoginHover(bool hover) { isLoginHovered = hover; notifyListeners(); }

  void togglePasswordVisibility() => isPasswordVisible.value = !isPasswordVisible.value;
  void toggleConfirmPasswordVisibility() => isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;

  void goToLogin() => _pageChangeCallback?.call('login');
  void goToDashboard() => _pageChangeCallback?.call('dashboard');

  Future<void> createAccount() async {
    userNameErrorNotifier.value = Validators.validateUserName(userNameController.text.trim());
    emailErrorNotifier.value = Validators.validateEmail(emailController.text.trim());
    passwordErrorNotifier.value = Validators.validatePassword(passwordController.text);
    confirmPasswordErrorNotifier.value = Validators.validateConfirmPassword(confirmPasswordController.text, passwordController.text);

    final allValid = [
      userNameErrorNotifier.value,
      emailErrorNotifier.value,
      passwordErrorNotifier.value,
      confirmPasswordErrorNotifier.value
    ].every((error) => error == null);

    if (!allValid) return;

    try {
      isLoading = true;
      notifyListeners();

      final response = await _authRepository.signUp(
        name: userNameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        confirmPassword: confirmPasswordController.text,
      );

      final token = response["token"];
      final userData = response["user"];

      if (token != null && userData != null) {
        final user = UserModel.fromJson(userData);
        await AuthViewModel.instance.setAuth(token: token, user: user);
      }

      isLoading = false;
      notifyListeners();

      goToDashboard();
    } catch (e) {
      isLoading = false;
      serverError = e.toString();
      notifyListeners();
    }
  }

  void disposeControllers() {
    userNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    isPasswordVisible.dispose();
    isConfirmPasswordVisible.dispose();
    userNameFocus.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    confirmPasswordFocus.dispose();
  }
}
