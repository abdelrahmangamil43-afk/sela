import 'package:material_ui/material_ui.dart';

import '../therapist_auth_validators.dart';
import '../widgets/therapist_auth_page.dart';
import '../widgets/therapist_auth_primary_button.dart';
import '../widgets/therapist_auth_text_field.dart';
import 'therapist_verify_email_screen.dart';

class TherapistSignUpScreen extends StatefulWidget {
  const TherapistSignUpScreen({super.key});

  @override
  State<TherapistSignUpScreen> createState() => _TherapistSignUpScreenState();
}

class _TherapistSignUpScreenState extends State<TherapistSignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Demo only: no account was created or code sent.'),
        ),
      );
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => const TherapistVerifyEmailScreen(
          purpose: TherapistVerificationPurpose.signUp,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TherapistAuthPage(
      title: 'Welcome',
      subtitle: 'Join our care circle',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TherapistAuthTextField(
              controller: _nameController,
              hintText: 'Enter Your Name',
              leadingIconAsset:
                  'lib/features/therapist_auth/assets/icons/person.png',
            ),
            const SizedBox(height: 10),
            TherapistAuthTextField(
              controller: _emailController,
              hintText: 'Enter Your Email',
              leadingIconAsset:
                  'lib/features/therapist_auth/assets/icons/email.png',
              keyboardType: TextInputType.emailAddress,
              validator: TherapistAuthValidators.email,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 10),
            TherapistAuthTextField(
              controller: _passwordController,
              hintText: 'Enter Your Password',
              leadingIconAsset:
                  'lib/features/therapist_auth/assets/icons/lock.png',
              obscureText: _obscurePassword,
              validator: TherapistAuthValidators.password,
              textInputAction: TextInputAction.next,
              onVisibilityPressed: () {
                setState(() => _obscurePassword = !_obscurePassword);
              },
            ),
            const SizedBox(height: 10),
            TherapistAuthTextField(
              controller: _confirmPasswordController,
              hintText: 'Confirm Password',
              leadingIconAsset:
                  'lib/features/therapist_auth/assets/icons/lock.png',
              obscureText: _obscureConfirmPassword,
              validator: (value) => TherapistAuthValidators.confirmPassword(
                value,
                _passwordController.text,
              ),
              textInputAction: TextInputAction.done,
              onVisibilityPressed: () {
                setState(
                  () => _obscureConfirmPassword = !_obscureConfirmPassword,
                );
              },
            ),
            const SizedBox(height: 16),
            TherapistAuthPrimaryButton(label: 'Sign Up', onPressed: _submit),
          ],
        ),
      ),
    );
  }
}
