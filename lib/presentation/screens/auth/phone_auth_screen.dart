import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/validators.dart';
import '../../providers/auth_provider.dart';

class PhoneAuthScreen extends ConsumerStatefulWidget {
  const PhoneAuthScreen({super.key});

  @override
  ConsumerState<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends ConsumerState<PhoneAuthScreen> {
  final _phoneFormKey = GlobalKey<FormState>();
  final _otpFormKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  String? _verificationId;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AuthState>(authStateNotifierProvider, (previous, next) {
      if (previous?.error != next.error && next.error != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error!)),
        );
      }

      if (!mounted || next.user == null) {
        return;
      }

      if (previous?.currentStep != next.currentStep &&
          next.currentStep == AuthStep.onboarding) {
        context.go('/onboarding');
      }
    });

    final authState = ref.watch(authStateNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Phone Verification')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Verify your number',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _verificationId == null
                            ? 'We’ll text you a one-time code so neighbors can trust who they’re meeting.'
                            : 'Enter the code we just sent to your phone.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 24),
                      if (_verificationId == null)
                        Form(
                          key: _phoneFormKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                                validator: Validators.validatePhoneNumber,
                                decoration: const InputDecoration(
                                  labelText: 'Phone number',
                                  hintText: '+256 700 123456',
                                ),
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: authState.isLoading
                                      ? null
                                      : () async {
                                          if (!_phoneFormKey.currentState!
                                              .validate()) {
                                            return;
                                          }

                                          await ref
                                              .read(
                                                authStateNotifierProvider
                                                    .notifier,
                                              )
                                              .requestPhoneVerification(
                                                phoneNumber:
                                                    _phoneController.text.trim(),
                                                onCodeSent: (verificationId) {
                                                  if (!mounted) {
                                                    return;
                                                  }

                                                  setState(() {
                                                    _verificationId =
                                                        verificationId;
                                                  });

                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    const SnackBar(
                                                      content: Text(
                                                        'Verification code sent.',
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                        },
                                  child: Text(
                                    authState.isLoading
                                        ? 'Sending code...'
                                        : 'Send verification code',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        Form(
                          key: _otpFormKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _otpController,
                                keyboardType: TextInputType.number,
                                validator: (value) =>
                                    Validators.validateMinLength(
                                      value,
                                      6,
                                      'Code',
                                    ),
                                decoration: const InputDecoration(
                                  labelText: '6-digit code',
                                ),
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: authState.isLoading
                                      ? null
                                      : () async {
                                          if (!_otpFormKey.currentState!
                                              .validate()) {
                                            return;
                                          }

                                          await ref
                                              .read(
                                                authStateNotifierProvider
                                                    .notifier,
                                              )
                                              .verifyPhoneCode(
                                                verificationId:
                                                    _verificationId!,
                                                smsCode:
                                                    _otpController.text.trim(),
                                              );
                                        },
                                  child: Text(
                                    authState.isLoading
                                        ? 'Verifying...'
                                        : 'Verify and continue',
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextButton(
                                onPressed: authState.isLoading
                                    ? null
                                    : () {
                                        setState(() {
                                          _verificationId = null;
                                          _otpController.clear();
                                        });
                                      },
                                child: const Text('Use a different number'),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
