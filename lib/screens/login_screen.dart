import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:enterprise_flutter_app/assets/styles.dart';
import 'package:enterprise_flutter_app/components/custom_button.dart';
import 'package:enterprise_flutter_app/components/custom_input.dart';
import 'package:enterprise_flutter_app/stores/auth_store.dart';
import 'package:enterprise_flutter_app/utils/validators.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _otpFormKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _submitPhone(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            SendOtpRequestedEvent(_phoneController.text.trim()),
          );
    }
  }

  void _submitOtp(BuildContext context, String phone) {
    if (_otpFormKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            VerifyOtpRequestedEvent(
              phoneNumber: phone,
              otpCode: _otpController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            context.go('/dashboard');
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.redAccent,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppStyles.lg),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppStyles.radiusLg),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppStyles.lg),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // App Brand Identity
                        Icon(Icons.explore, size: 50, color: theme.colorScheme.primary),
                        const SizedBox(height: 12),
                        Text(
                          'Terra Login',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Secure access to your navigation board',
                          style: theme.textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 28),

                        // Form Layouts (Phone Entry or OTP Entry)
                        if (state is! OtpVerificationSent) ...[
                          // Phone Entry Layout
                          Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                CustomInput(
                                  controller: _phoneController,
                                  label: 'Phone Number',
                                  hint: '+1234567890',
                                  keyboardType: TextInputType.phone,
                                  prefixIcon: Icons.phone_android,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Phone number is required';
                                    }
                                    if (!Validators.isValidPhone(value)) {
                                      return 'Enter a valid phone number';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 20),
                                SizedBox(
                                  width: double.infinity,
                                  child: CustomButton(
                                    text: 'Send Verification Code',
                                    isLoading: state is AuthLoading,
                                    onPressed: () => _submitPhone(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ] else ...[
                          // OTP Verification Layout
                          Form(
                            key: _otpFormKey,
                            child: Column(
                              children: [
                                Text(
                                  'Verification code sent to\n${state.phoneNumber}',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 16),
                                CustomInput(
                                  controller: _otpController,
                                  label: '6-Digit OTP',
                                  hint: '123456 (Mock Code)',
                                  keyboardType: TextInputType.number,
                                  prefixIcon: Icons.lock_clock,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'OTP code is required';
                                    }
                                    if (!Validators.isValidOtp(value)) {
                                      return 'Enter a valid 6-digit code';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 20),
                                SizedBox(
                                  width: double.infinity,
                                  child: CustomButton(
                                    text: 'Confirm OTP',
                                    isLoading: state is AuthLoading,
                                    onPressed: () => _submitOtp(context, state.phoneNumber),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    context.read<AuthBloc>().add(AppStartedEvent());
                                  },
                                  child: const Text('Change Phone Number'),
                                ),
                              ],
                            ),
                          ),
                        ],

                        // SSO Separator Line
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            const Expanded(child: Divider()),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: AppStyles.sm),
                              child: Text(
                                'OR CONTINUE WITH',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: 10,
                                  letterSpacing: 1.0,
                                ),
                              ),
                            ),
                            const Expanded(child: Divider()),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Google SSO Button
                        OutlinedButton.icon(
                          onPressed: state is AuthLoading
                              ? null
                              : () {
                                  context.read<AuthBloc>().add(GoogleLoginRequestedEvent());
                                },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppStyles.radiusMd),
                            ),
                          ),
                          icon: const Icon(Icons.account_circle, color: Colors.redAccent),
                          label: Text(
                            'Sign In with Google',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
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
