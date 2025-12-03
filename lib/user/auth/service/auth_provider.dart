import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/user/model/auth_model.dart';
import 'package:flutter_application_1/user/auth/service/auth_service.dart';
import 'package:flutter_riverpod/legacy.dart';

class AuthFormNotifier extends StateNotifier<AuthFormState>{
  AuthFormNotifier() : super(AuthFormState()) {
    state = AuthFormState();
  }

  void togglePasswordVisibility() {
    state = state.copyWith(isPasswordHidden: !state.isPasswordHidden);
  }

  void updateName(String name) {
    String? error;
    if (name.isEmpty) {
      error = "Name is required";
    } else if (name.length < 6) {
      error = "Provide Your Full Name";
    }
    state = state.copyWith(name: name, nameError: error);
  }

  void updateEmail(String email) {
    String? error;
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}');
    if (email.isEmpty) {
      error = "Email is required";
    } else if (!emailRegex.hasMatch(email)) {
      error = "Enter a valid email address";
    }
    state = state.copyWith(email: email, emailError: error);
  }

  void updatePassword(String password) {
    String? error;
    if (password.isEmpty) {
      error = "Password is required";
    } else if (password.length < 6) {
      error = "Password must be at least 6 characters long";
    }
    state = state.copyWith(password: password, passwordError: error);
  }

  void setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }
}

final authFormProvider =
    StateNotifierProvider<AuthFormNotifier, AuthFormState>(
  (ref) => AuthFormNotifier(),
);

// FIXED: Use AuthMethod
final authMethodProvider = Provider<AuthMethod>((ref) {
  return AuthMethod();
});
