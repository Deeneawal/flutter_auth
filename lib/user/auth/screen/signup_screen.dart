import "package:flutter/material.dart";
import "package:flutter_application_1/core/common/widget/my_button.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import 'package:flutter_application_1/user/auth/service/auth_provider.dart';
import 'package:flutter_application_1/user/auth/screen/user_login_screen.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _nameFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  @override
  void dispose() {
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  Future<void> _signUpUser() async {
    final formState = ref.read(authFormProvider);
    final formNotifier = ref.read(authFormProvider.notifier);
    final authMethod = ref.read(authMethodProvider);

    // Validate form before submission
    if (!formState.isFormValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fix the errors in the form")),
      );
      return;
    }

    formNotifier.setLoading(true);
    try {
      final res = await authMethod.signUpUser(
        name: formState.name,
        email: formState.email,
        password: formState.password,
      );
      
      if (res == "success") {
        // Show success message before navigation
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Account created successfully, Now Login"),
              backgroundColor: Colors.green,
            ),
          );
          // Navigate after showing snackbar
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const UserLoginScreen()),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(res),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } finally {
      if (mounted) {
        formNotifier.setLoading(false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(authFormProvider);
    final formNotifier = ref.read(authFormProvider.notifier);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // TOP IMAGE (takes fixed proportion)
            Expanded(
              flex: 2,
              child: SizedBox(
                width: double.infinity,
                child: Image.asset(
                  "assets/signup.jpeg",
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // FORM AREA (fills remaining space)
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextField(
                      focusNode: _nameFocusNode,
                      onChanged: (value) => formNotifier.updateName(value),
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _emailFocusNode.requestFocus(),
                      autocorrect: false,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.person),
                        border: const OutlineInputBorder(),
                        labelText: 'Enter your Name',
                        hintText: 'Enter Name',
                        errorText: formState.nameError,
                        errorMaxLines: 2,
                      ),
                    ),
                    const SizedBox(height: 15),

                    TextField(
                      focusNode: _emailFocusNode,
                      onChanged: (value) => formNotifier.updateEmail(value),
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      onSubmitted: (_) => _passwordFocusNode.requestFocus(),
                      autocorrect: false,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.email),
                        border: const OutlineInputBorder(),
                        labelText: 'Enter your email',
                        hintText: 'Enter email',
                        errorText: formState.emailError,
                        errorMaxLines: 2,
                      ),
                    ),
                    const SizedBox(height: 15),

                    TextField(
                      focusNode: _passwordFocusNode,
                      onChanged: (value) => formNotifier.updatePassword(value),
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) {
                        if (formState.isFormValid && !formState.isLoading) {
                          _signUpUser();
                        }
                      },
                      obscureText: formState.isPasswordHidden,
                      autocorrect: false,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            formState.isPasswordHidden
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () => formNotifier.togglePasswordVisibility(),
                        ),
                        border: const OutlineInputBorder(),
                        labelText: 'Enter your password',
                        hintText: 'Enter password',
                        errorText: formState.passwordError,
                        errorMaxLines: 2,
                      ),
                    ),
                    const SizedBox(height: 20),
                    formState.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : MyButtons(
                            onTap: formState.isFormValid && !formState.isLoading
                                ? _signUpUser
                                : () {},
                            text: "Sign Up",
                          ),

                    Spacer(), // pushes footer to the bottom

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Already have an account?'),
                        const SizedBox(width: 5),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            "Login",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

