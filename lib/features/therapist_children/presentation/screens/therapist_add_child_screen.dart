import 'package:material_ui/material_ui.dart';

import '../../../therapist_auth/presentation/therapist_auth_palette.dart';
import '../../therapist_children_assets.dart';

class TherapistAddChildScreen extends StatefulWidget {
  const TherapistAddChildScreen({super.key});

  @override
  State<TherapistAddChildScreen> createState() =>
      _TherapistAddChildScreenState();
}

class _TherapistAddChildScreenState extends State<TherapistAddChildScreen> {
  final _formKey = GlobalKey<FormState>();

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Demo only — no backend is connected.')),
      );
  }

  TextStyle _style(double size, [Color color = Colors.black]) => TextStyle(
    fontFamily: 'Inter',
    fontSize: size,
    height: 1.2,
    fontWeight: FontWeight.w500,
    color: color,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.15, 1],
            colors: [Colors.white, Color(0xFF9CB8BB)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () => Navigator.of(context).maybePop(),
                      style: TextButton.styleFrom(
                        foregroundColor: TherapistAuthPalette.primary,
                        padding: EdgeInsets.zero,
                      ),
                      icon: const Icon(Icons.arrow_back_ios, size: 12),
                      label: Text(
                        'Back',
                        style: _style(12, TherapistAuthPalette.primary),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('Create child account', style: _style(18)),
                  const SizedBox(height: 8),
                  Text(
                    'Therapist-created login for the family',
                    style: _style(12, const Color(0xFF888888)),
                  ),
                  const SizedBox(height: 16),

                  const _AccountField(hint: 'Child Name'),
                  const _AccountField(hint: 'Age', isAge: true),
                  const _AccountField(hint: 'Parent Name'),

                  const _AccountField(
                    hint: 'username',
                    iconAsset: TherapistChildrenAssets.personIcon,
                  ),
                  const _AccountField(
                    hint: 'Password',
                    iconAsset: TherapistChildrenAssets.lockIcon,
                    isPassword: true,
                  ),

                  Text('Teacher for this child', style: _style(18)),
                  const SizedBox(height: 8),

                  const _AccountField(hint: 'Teacher Name'),
                  const _AccountField(
                    hint: 'username',
                    iconAsset: TherapistChildrenAssets.personIcon,
                  ),
                  const _AccountField(
                    hint: 'Password',
                    iconAsset: TherapistChildrenAssets.lockIcon,
                    isPassword: true,
                  ),

                  Text(
                    'Only the therapist can change the username or password '
                    'afterwards.',
                    style: _style(11, const Color(0xFF777777)),
                  ),
                  const SizedBox(height: 8),

                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: TherapistAuthPalette.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Create accounts',
                        style: _style(16, Colors.white),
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
  }
}

class _AccountField extends StatefulWidget {
  const _AccountField({
    required this.hint,
    this.iconAsset,
    this.isPassword = false,
    this.isAge = false,
  });

  final String hint;
  final String? iconAsset;
  final bool isPassword;
  final bool isAge;

  @override
  State<_AccountField> createState() => _AccountFieldState();
}

class _AccountFieldState extends State<_AccountField> {
  late bool _hidden = widget.isPassword;

  String? _validate(String? value) {
    final text = value?.trim() ?? '';

    if (text.isEmpty) {
      switch (widget.hint) {
        case 'Child Name':
          return 'Please enter the child name.';
        case 'Parent Name':
          return 'Please enter the parent name.';
        case 'Teacher Name':
          return 'Please enter the teacher name.';
        case 'Age':
          return 'Please enter the child age.';
        case 'username':
          return 'Please enter a username.';
        case 'Password':
          return 'Please enter your password.';
      }
      return 'This field is required.';
    }

    if (widget.isAge) {
      final age = int.tryParse(text);
      if (age == null || age < 1 || age > 18) {
        return 'Enter an age from 1 to 18.';
      }
    }

    if (widget.isPassword && text.length < 8) {
      return 'Password must be at least 8 characters.';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    );

    final errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Colors.red, width: 1),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        obscureText: _hidden,
        keyboardType: widget.isAge ? TextInputType.number : TextInputType.text,
        textInputAction: TextInputAction.next,
        validator: _validate,
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 15,
          ),
          border: border,
          enabledBorder: border,
          focusedBorder: border,
          errorBorder: errorBorder,
          focusedErrorBorder: errorBorder,
          errorStyle: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 11,
            color: Colors.red,
            height: 1.2,
          ),
          prefixIcon: widget.iconAsset == null
              ? null
              : Padding(
                  padding: const EdgeInsets.all(14),
                  child: Image.asset(
                    widget.iconAsset!,
                    width: 20,
                    height: 20,
                    fit: BoxFit.contain,
                  ),
                ),
          suffixIcon: widget.isPassword
              ? IconButton(
                  tooltip: _hidden ? 'Show password' : 'Hide password',
                  icon: Icon(
                    _hidden
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 18,
                  ),
                  onPressed: () {
                    setState(() => _hidden = !_hidden);
                  },
                )
              : null,
        ),
      ),
    );
  }
}
