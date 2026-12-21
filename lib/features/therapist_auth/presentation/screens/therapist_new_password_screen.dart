import 'package:material_ui/material_ui.dart';

import '../therapist_auth_validators.dart';
import '../widgets/therapist_auth_page.dart';
import '../widgets/therapist_auth_primary_button.dart';
import '../widgets/therapist_auth_text_field.dart';

class TherapistNewPasswordScreen extends StatefulWidget {
  const TherapistNewPasswordScreen({super.key});

  @override
  State<TherapistNewPasswordScreen> createState() =>
      _TherapistNewPasswordScreenState();
}

class _TherapistNewPasswordScreenState
    extends State<TherapistNewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Demo only: the password was not saved.')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return TherapistAuthPage(
      title: 'Create new password',
      subtitle:
          'Your new password must be different from previous used password',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TherapistAuthTextField(
              controller: _passwordController,
              hintText: 'New Password',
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
            TherapistAuthPrimaryButton(label: 'Save', onPressed: _save),
          ],
        ),
      ),
    );
  }
}
