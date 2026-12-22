import 'package:material_ui/material_ui.dart';

import '../widgets/therapist_auth_page.dart';
import '../widgets/therapist_auth_primary_button.dart';
import '../widgets/therapist_otp_input.dart';
import 'therapist_new_password_screen.dart';

enum TherapistVerificationPurpose { signUp, passwordReset }

class TherapistVerifyEmailScreen extends StatefulWidget {
  const TherapistVerifyEmailScreen({required this.purpose, super.key});

  final TherapistVerificationPurpose purpose;

  @override
  State<TherapistVerifyEmailScreen> createState() =>
      _TherapistVerifyEmailScreenState();
}

class _TherapistVerifyEmailScreenState
    extends State<TherapistVerifyEmailScreen> {
  String _code = '';

  void _showDemoMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _verify() {
    if (_code.length != 4) return;

    if (widget.purpose == TherapistVerificationPurpose.passwordReset) {
      _showDemoMessage('Demo only: the code was not verified.');
      Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => const TherapistNewPasswordScreen(),
        ),
      );
      return;
    }

    _showDemoMessage('Demo only: no code was verified or account created.');
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return TherapistAuthPage(
      title: 'Verify your email',
      subtitle: 'Please enter the 4-digit code for your email',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TherapistOtpInput(
            onChanged: (value) => setState(() => _code = value),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () => _showDemoMessage(
              'Demo only: a new verification code was not sent.',
            ),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF064B55),
              padding: const EdgeInsets.symmetric(vertical: 7),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text(
              'Resend code',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 8),
          TherapistAuthPrimaryButton(
            label: 'Verify',
            onPressed: _code.length == 4 ? _verify : null,
          ),
        ],
      ),
    );
  }
}
