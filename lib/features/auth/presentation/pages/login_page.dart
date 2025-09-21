import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators/validator.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../bloc/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _clearFields() {
    _emailCtrl.clear();
    _passCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            _clearFields();
            showDialog(
              barrierDismissible: false,
              context: context,
              builder: (_) => AppDialog(
                title: "Success",
                message: "Login successful 🎉",
                success: true,
                onOk: () {
                  Navigator.pushReplacementNamed(context, "/home");
                },
              ),
            );
          }
          if (state is AuthError) {
            showDialog(
              context: context,
              builder: (_) => AppDialog(
                title: "Error",
                message: state.message,
                success: false,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          /// Logo or icon
                          const Icon(
                            Icons.school_rounded,
                            size: 72,
                            color: Colors.blue,
                          ),
                          const SizedBox(height: 16),

                          /// Title
                          Text(
                            "Welcome Back 👋",
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Login to continue your learning journey",
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: Colors.grey[600]),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 32),

                          /// Email or phone
                          AppTextField(
                            controller: _emailCtrl,
                            label: "Email or Phone",
                            hint: "Enter your email or phone",
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) =>
                                Validator.validateEmailOrPhone(value ?? ""),
                            prefixIcon: Icons.email,
                          ),
                          const SizedBox(height: 16),

                          /// Password
                          AppTextField(
                            controller: _passCtrl,
                            label: "Password",
                            hint: "Enter your password",
                            obscureText: _obscurePassword,
                            validator: (value) =>
                                Validator.validatePassword(value ?? ""),
                            prefixIcon: Icons.lock,
                            suffixIcon: _obscurePassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                            onSuffixTap: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),

                          const SizedBox(height: 24),

                          /// Login button
                          AppButton(
                            label: "Login",
                            isLoading: isLoading,
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                context.read<AuthBloc>().add(
                                  LoginRequested(
                                    _emailCtrl.text.trim(),
                                    _passCtrl.text.trim(),
                                  ),
                                );
                              }
                            },
                          ),

                          const SizedBox(height: 16),

                          /// Forgot password
                          TextButton(
                            onPressed: () {
                              debugPrint("Navigate to Forgot Password");
                              // Navigator.pushNamed(context, "/forgot-password");
                            },
                            child: const Text(
                              "Forgot Password?",
                              style: TextStyle(color: Colors.blue),
                            ),
                          ),
                        ],
                      ),
                    ),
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
