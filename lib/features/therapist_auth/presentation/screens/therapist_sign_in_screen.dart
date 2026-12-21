import 'package:material_ui/material_ui.dart';

import '../therapist_auth_palette.dart';
import '../therapist_auth_validators.dart';
import '../widgets/therapist_auth_primary_button.dart';
import '../widgets/therapist_auth_text_field.dart';
import 'therapist_forgot_password_screen.dart';
import '../../../therapist_home/presentation/screens/therapist_home_screen.dart';
import 'therapist_sign_up_screen.dart';

class TherapistSignInScreen extends StatefulWidget {
  const TherapistSignInScreen({super.key});

  @override
  State<TherapistSignInScreen> createState() => _TherapistSignInScreenState();
}

class _TherapistSignInScreenState extends State<TherapistSignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    Navigator.of(context).pushReplacement<void, void>(
      MaterialPageRoute<void>(builder: (_) => const TherapistHomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TherapistAuthPalette.backgroundBottom,
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0, 0.29, 0.49, 0.74, 1],
            colors: [
              TherapistAuthPalette.backgroundTop,
              TherapistAuthPalette.backgroundLight,
              TherapistAuthPalette.backgroundMiddle,
              Color(0xFFBACDD0),
              TherapistAuthPalette.backgroundBottom,
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildHeader(),
                            const SizedBox(height: 25),
                            const Text(
                              'Welcome Back',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: TherapistAuthPalette.heading,
                                fontSize: 24,
                                height: 1.2,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Sign in to your care circle',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: TherapistAuthPalette.subtitle,
                                fontSize: 16,
                                height: 1.25,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 40),
                            TherapistAuthTextField(
                              controller: _emailController,
                              hintText: 'Enter Your Email',
                              leadingIconAsset: 'lib/features/therapist_auth/assets/icons/email.png',
                              keyboardType: TextInputType.emailAddress,
                              validator: TherapistAuthValidators.email,
                            ),
                            const SizedBox(height: 16),
                            TherapistAuthTextField(
                              controller: _passwordController,
                              hintText: 'Enter Your Password',
                              leadingIconAsset: 'lib/features/therapist_auth/assets/icons/lock.png',
                              obscureText: _obscurePassword,
                              validator: TherapistAuthValidators.password,
                              onVisibilityPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                            const SizedBox(height: 12),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {
                                  Navigator.of(context).push<void>(
                                    MaterialPageRoute<void>(
                                      builder: (_) =>
                                          const TherapistForgotPasswordScreen(),
                                    ),
                                  );
                                },
                                style: TextButton.styleFrom(
                                  foregroundColor:
                                      TherapistAuthPalette.primaryText,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 4,
                                  ),
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: const Text(
                                  'Forgot Password?',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 43),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).push<void>(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        const TherapistSignUpScreen(),
                                  ),
                                );
                              },
                              style: TextButton.styleFrom(
                                foregroundColor:
                                    TherapistAuthPalette.primaryText,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 2,
                                ),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text(
                                'Create account',
                                style: TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 21),
                            TherapistAuthPrimaryButton(
                              label: 'Sign In',
                              onPressed: _submit,
                            ),
                            const Spacer(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 90,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 10,
            child: Image.asset(
              'lib/features/therapist_auth/assets/sela_logo.png',
              width: 55,
              height: 73,
              fit: BoxFit.contain,
              semanticLabel: 'Sela',
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              tooltip: 'Back',
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 40, height: 44),
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 21,
                color: TherapistAuthPalette.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
