import 'package:createrai/commen/widgets/app_button.dart';
import 'package:createrai/core/di/injection.dart';
import 'package:createrai/core/theme/app_theme.dart';
import 'package:createrai/features/auth/presentation/cubit/signup_cubit.dart';
import 'package:createrai/features/auth/presentation/cubit/signup_state.dart';
import 'package:createrai/features/auth/presentation/screens/login_screen.dart';
import 'package:createrai/features/auth/presentation/screens/verify_otp_screen.dart';
import 'package:createrai/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _genderController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  void _showGenderPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Select Gender',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text(
                  'Male',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  _genderController.text = 'Male';
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text(
                  'Female',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  _genderController.text = 'Female';
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text(
                  'Other',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  _genderController.text = 'Other';
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showDatePicker() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppTheme.primary,
              onPrimary: Colors.white,
              surface: AppTheme.surface,
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (date != null) {
      _dobController.text = date.toString().split(' ').first;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SignupCubit>(),
      child: BlocListener<SignupCubit, SignupState>(
        listener: (context, state) {
          if (state is SignupSuccess) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) =>
                    VerifyOtpScreen(email: _emailController.text),
              ),
            );
          } else if (state is SignupError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppTheme.error,
              ),
            );
          }
        },
        child: Scaffold(
          backgroundColor: AppTheme.background,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    'Create Account',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Start your creative journey today',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 40),
                  AuthTextField(
                    label: 'Username',
                    hintText: 'testuser',
                    prefixIcon: Icons.alternate_email_rounded,
                    controller: _usernameController,
                  ),
                  const SizedBox(height: 20),
                  AuthTextField(
                    label: 'Email',
                    hintText: 'hello@creator.ai',
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    controller: _emailController,
                  ),
                  const SizedBox(height: 20),
                  AuthTextField(
                    label: 'Password',
                    hintText: '••••••••',
                    prefixIcon: Icons.lock_outline_rounded,
                    isPassword: true,
                    controller: _passwordController,
                  ),
                  const SizedBox(height: 20),
                  AuthTextField(
                    label: 'Confirm Password',
                    hintText: '••••••••',
                    prefixIcon: Icons.lock_reset_rounded,
                    isPassword: true,
                    controller: _confirmPasswordController,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: AuthTextField(
                          label: 'Gender',
                          hintText: 'Select',
                          prefixIcon: Icons.transgender_rounded,
                          controller: _genderController,
                          readOnly: true,
                          onTap: _showGenderPicker,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AuthTextField(
                          label: 'DOB',
                          hintText: 'YYYY-MM-DD',
                          prefixIcon: Icons.calendar_month_rounded,
                          controller: _dobController,
                          readOnly: true,
                          onTap: _showDatePicker,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  BlocBuilder<SignupCubit, SignupState>(
                    builder: (context, state) {
                      return AppButton(
                        label: 'Sign Up',
                        icon: Icons.arrow_forward_rounded,
                        isLoading: state is SignupLoading,
                        onPressed: () {
                          if (_passwordController.text !=
                              _confirmPasswordController.text) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Passwords do not match'),
                                backgroundColor: AppTheme.error,
                              ),
                            );
                            return;
                          }
                          if (_genderController.text.isEmpty ||
                              _dobController.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please fill in all fields'),
                                backgroundColor: AppTheme.error,
                              ),
                            );
                            return;
                          }
                          context.read<SignupCubit>().signup(
                            username: _usernameController.text,
                            email: _emailController.text,
                            password: _passwordController.text,
                            gender: _genderController.text,
                            dob: _dobController.text,
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Already have an account? ',
                        style: TextStyle(color: AppTheme.textSecondary),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
