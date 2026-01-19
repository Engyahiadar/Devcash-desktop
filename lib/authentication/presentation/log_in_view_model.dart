// lib/authentication/presentation/log_in_view_model.dart
import 'package:flutter/material.dart';
import '../../utils/validators.dart';
import '../../services/api_client.dart';
import '../api/auth_api_service.dart';
import '../data/auth_repository_impl.dart';
import '../auth_view_model.dart';
import '../models/auth/user_model.dart';

class LoginViewModel extends ChangeNotifier {
  // Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Focus nodes
  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();

  // Hover states
  bool isForgetHovered = false;
  bool isSignUpHovered = false;

  // Password visibility
  final isPasswordVisible = ValueNotifier(false);

  // Error notifiers
  final emailErrorNotifier = ValueNotifier<String?>(null);
  final passwordErrorNotifier = ValueNotifier<String?>(null);

  // Loading + server error
  bool isLoading = false;
  String? serverError;

  Function(String)? _pageChangeCallback;
  void setPageChangeCallback(Function(String) callback) => _pageChangeCallback = callback;

  void toggleForgetHover(bool hover) { isForgetHovered = hover; notifyListeners(); }
  void toggleSignUpHover(bool hover) { isSignUpHovered = hover; notifyListeners(); }
  void togglePasswordVisibility() => isPasswordVisible.value = !isPasswordVisible.value;

  void goToSignup() => _pageChangeCallback?.call('signup');
  void goToDashboard() => _pageChangeCallback?.call('dashboard');
  void goToResetPassword() => _pageChangeCallback?.call('resetPassword');

  Future<void> login() async {
    emailErrorNotifier.value = Validators.validateEmail(emailController.text.trim());
    passwordErrorNotifier.value = Validators.validatePassword(passwordController.text);

    final allValid = [
      emailErrorNotifier.value,
      passwordErrorNotifier.value,
    ].every((error) => error == null);

    if (!allValid) return;

    try {
      isLoading = true;
      notifyListeners();

      final apiClient = ApiClient();
      final api = AuthApiService(apiClient);
      final repo = AuthRepositoryImpl(api);

      final response = await repo.login(
        email: emailController.text.trim(),
        password: passwordController.text,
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
    emailController.dispose();
    passwordController.dispose();
    isPasswordVisible.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
  }
}
