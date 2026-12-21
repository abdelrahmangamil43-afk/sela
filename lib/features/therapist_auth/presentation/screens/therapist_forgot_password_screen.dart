import 'package:material_ui/material_ui.dart';

import '../therapist_auth_validators.dart';
import '../widgets/therapist_auth_page.dart';
import '../widgets/therapist_auth_primary_button.dart';
import '../widgets/therapist_auth_text_field.dart';
import 'therapist_verify_email_screen.dart';

class TherapistForgotPasswordScreen extends StatefulWidget {
  const TherapistForgotPasswordScreen({super.key});

  @override
  State<TherapistForgotPasswordScreen> createState() =>
      _TherapistForgotPasswordScreenState();
}

class _TherapistForgotPasswordScreenState
    extends State<TherapistForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _sendCode() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Demo only: no reset code was sent.')),
      );
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => const TherapistVerifyEmailScreen(
          purpose: TherapistVerificationPurpose.passwordReset,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TherapistAuthPage(
      title: 'Forgot Password?',
      subtitle: "We'll send a reset code to your email.",
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TherapistAuthTextField(
              controller: _emailController,
              hintText: 'Enter Your Email',
              leadingIconAsset:
                  'lib/features/therapist_auth/assets/icons/email.png',
              keyboardType: TextInputType.emailAddress,
              validator: TherapistAuthValidators.email,
              textInputAction: TextInputAction.done,
            ),
            const SizedBox(height: 16),
            TherapistAuthPrimaryButton(
              label: 'Send Code',
              onPressed: _sendCode,
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF064B55),
                padding: const EdgeInsets.symmetric(vertical: 8),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'Back to sign in',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
