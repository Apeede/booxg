import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../config/theme/app_colors.dart';
import '../../../core/utils/validators.dart';
import '../../providers/auth_provider.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _loginFormKey = GlobalKey<FormState>();
  final _signupFormKey = GlobalKey<FormState>();
  final _loginEmailController = TextEditingController();
  final _loginPasswordController = TextEditingController();
  final _signupEmailController = TextEditingController();
  final _signupPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureLoginPassword = true;
  bool _obscureSignupPassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _loginEmailController.dispose();
    _loginPasswordController.dispose();
    _signupEmailController.dispose();
    _signupPasswordController.dispose();
    _confirmPasswordController.dispose();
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

      if (previous?.currentStep != next.currentStep) {
        switch (next.currentStep) {
          case AuthStep.onboarding:
            context.go('/onboarding');
            break;
          case AuthStep.authenticated:
            context.go('/home');
            break;
          default:
            break;
        }
      }
    });

    final authState = ref.watch(authStateNotifierProvider);
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 920;

              return Row(
                children: [
                  if (isWide)
                    const Expanded(
                      child: _AuthHeroPanel(),
                    ),
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (!isWide) const _CompactHero(),
                                  Text(
                                    'Welcome to BOOXG',
                                    style: theme.textTheme.headlineSmall,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Discover books nearby, trade meaningfully, and build a reading circle that feels local.',
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 24),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF3ECE4),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: const TabBar(
                                      indicatorSize: TabBarIndicatorSize.tab,
                                      dividerColor: Colors.transparent,
                                      tabs: [
                                        Tab(text: 'Sign In'),
                                        Tab(text: 'Create Account'),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  SizedBox(
                                    height: 380,
                                    child: TabBarView(
                                      children: [
                                        _buildLoginForm(authState),
                                        _buildSignupForm(authState),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: OutlinedButton.icon(
                                          onPressed: authState.isLoading
                                              ? null
                                              : () {
                                                  ref
                                                      .read(
                                                        authStateNotifierProvider
                                                            .notifier,
                                                      )
                                                      .signInWithGoogle();
                                                },
                                          icon: const Icon(Icons.g_mobiledata),
                                          label: const Text('Continue with Google'),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    width: double.infinity,
                                    child: TextButton.icon(
                                      onPressed: authState.isLoading
                                          ? null
                                          : () => context.push('/auth/phone'),
                                      icon: const Icon(Icons.phone_rounded),
                                      label: const Text('Use phone verification'),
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
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLoginForm(AuthState authState) {
    return Form(
      key: _loginFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _loginEmailController,
            keyboardType: TextInputType.emailAddress,
            validator: Validators.validateEmail,
            decoration: const InputDecoration(
              labelText: 'Email',
              hintText: 'reader@booxg.com',
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _loginPasswordController,
            obscureText: _obscureLoginPassword,
            validator: (value) =>
                Validators.validateRequired(value, 'Password'),
            decoration: InputDecoration(
              labelText: 'Password',
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _obscureLoginPassword = !_obscureLoginPassword;
                  });
                },
                icon: Icon(
                  _obscureLoginPassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: authState.isLoading
                  ? null
                  : () async {
                      final email = _loginEmailController.text.trim();
                      final emailError = Validators.validateEmail(email);

                      if (emailError != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(emailError)),
                        );
                        return;
                      }

                      await ref
                          .read(authStateNotifierProvider.notifier)
                          .resetPassword(email: email);

                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Password reset instructions have been sent.',
                            ),
                          ),
                        );
                      }
                    },
              child: const Text('Forgot password?'),
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: authState.isLoading
                  ? null
                  : () async {
                      if (!_loginFormKey.currentState!.validate()) {
                        return;
                      }

                      await ref
                          .read(authStateNotifierProvider.notifier)
                          .signInWithEmail(
                            email: _loginEmailController.text.trim(),
                            password: _loginPasswordController.text.trim(),
                          );
                    },
              child: Text(authState.isLoading ? 'Signing in...' : 'Sign In'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignupForm(AuthState authState) {
    return Form(
      key: _signupFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _signupEmailController,
            keyboardType: TextInputType.emailAddress,
            validator: Validators.validateEmail,
            decoration: const InputDecoration(
              labelText: 'Email',
              hintText: 'reader@booxg.com',
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _signupPasswordController,
            obscureText: _obscureSignupPassword,
            validator: Validators.validatePassword,
            decoration: InputDecoration(
              labelText: 'Password',
              helperText: '8+ characters, uppercase, lowercase, number',
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _obscureSignupPassword = !_obscureSignupPassword;
                  });
                },
                icon: Icon(
                  _obscureSignupPassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _confirmPasswordController,
            obscureText: _obscureConfirmPassword,
            validator: (value) => Validators.validateConfirmPassword(
              value,
              _signupPasswordController.text,
            ),
            decoration: InputDecoration(
              labelText: 'Confirm password',
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  });
                },
                icon: Icon(
                  _obscureConfirmPassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                color: AppColors.accent,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'After sign-up we’ll set up your shelf preferences, exchange style, and neighborhood.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: authState.isLoading
                  ? null
                  : () async {
                      if (!_signupFormKey.currentState!.validate()) {
                        return;
                      }

                      await ref
                          .read(authStateNotifierProvider.notifier)
                          .signUpWithEmail(
                            email: _signupEmailController.text.trim(),
                            password: _signupPasswordController.text.trim(),
                          );
                    },
              child: Text(
                authState.isLoading ? 'Creating account...' : 'Create Account',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AuthHeroPanel extends StatelessWidget {
  const _AuthHeroPanel();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF6EDE2),
            Color(0xFFEBD5C4),
            Color(0xFFD5B49E),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.72),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'AI-powered neighborhood book exchange',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
            const Spacer(),
            Text(
              'Turn your shelf into a local reading network.',
              style: theme.textTheme.displayLarge?.copyWith(fontSize: 42),
            ),
            const SizedBox(height: 16),
            Text(
              'BOOXG helps students, clubs, and urban readers discover books close to them and keep stories moving through community.',
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: const [
                _HeroChip(label: 'Nearby discoveries'),
                _HeroChip(label: 'Safer exchanges'),
                _HeroChip(label: 'Thoughtful recommendations'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CompactHero extends StatelessWidget {
  const _CompactHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF6EDE2), Color(0xFFE8D2C1)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Borrow, swap, or gift books nearby with a warm community-first experience.',
      ),
    );
  }
}

class _HeroChip extends StatelessWidget {
  final String label;

  const _HeroChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label),
    );
  }
}
