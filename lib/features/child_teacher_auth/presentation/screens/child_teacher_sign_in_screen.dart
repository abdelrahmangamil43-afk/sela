import 'package:material_ui/material_ui.dart';

import '../../../therapist_auth/presentation/widgets/therapist_auth_page.dart';
import '../../../therapist_auth/presentation/widgets/therapist_auth_primary_button.dart';
import '../../../therapist_auth/presentation/widgets/therapist_auth_text_field.dart';

class ChildTeacherSignInScreen extends StatefulWidget {
  const ChildTeacherSignInScreen({super.key});

  @override
  State<ChildTeacherSignInScreen> createState() =>
      _ChildTeacherSignInScreenState();
}

class _ChildTeacherSignInScreenState extends State<ChildTeacherSignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateUsername(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your username.';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your password.';
    return null;
  }

  void _signIn() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Demo only: no user has been signed in.')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return TherapistAuthPage(
      title: 'Welcome Back',
      subtitle:
          'Sign in with the username and password your therapist gave you',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TherapistAuthTextField(
              controller: _usernameController,
              hintText: 'Your username',
              leadingIconAsset:
                  'lib/features/therapist_auth/assets/icons/person.png',
              keyboardType: TextInputType.text,
              validator: _validateUsername,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 14),
            TherapistAuthTextField(
              controller: _passwordController,
              hintText: 'Your Password',
              leadingIconAsset:
                  'lib/features/therapist_auth/assets/icons/lock.png',
              obscureText: _obscurePassword,
              validator: _validatePassword,
              textInputAction: TextInputAction.done,
              onVisibilityPressed: () {
                setState(() => _obscurePassword = !_obscurePassword);
              },
            ),
            const SizedBox(height: 16),
            TherapistAuthPrimaryButton(label: 'Sign In', onPressed: _signIn),
          ],
        ),
      ),
    );
  }
}
