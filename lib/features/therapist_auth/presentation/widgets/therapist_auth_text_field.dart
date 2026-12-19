import 'package:material_ui/material_ui.dart';

import '../therapist_auth_palette.dart';

class TherapistAuthTextField extends StatelessWidget {
  const TherapistAuthTextField({
    required this.controller,
    required this.hintText,
    this.leadingIcon,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.onVisibilityPressed,
    super.key,
  });

  final TextEditingController controller;
  final String hintText;
  final IconData? leadingIcon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final VoidCallback? onVisibilityPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        obscureText: obscureText,
        autocorrect: false,
        enableSuggestions: !obscureText,
        style: const TextStyle(
          color: TherapistAuthPalette.fieldHint,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            wordSpacing: 0.5,
            color: TherapistAuthPalette.fieldHint,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          prefixIcon: leadingIcon == null
              ? null
              : Icon(
                  leadingIcon,
                  size: 24,
                  color: TherapistAuthPalette.fieldIcon,
                ),
          prefixIconConstraints: leadingIcon == null
              ? null
              : const BoxConstraints(minWidth: 52),
          suffixIcon: onVisibilityPressed == null
              ? null
              : IconButton(
                  onPressed: onVisibilityPressed,
                  tooltip: obscureText ? 'Show password' : 'Hide password',
                  icon: Icon(
                    obscureText
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 22,
                    color: TherapistAuthPalette.fieldIcon,
                  ),
                ),
          contentPadding: leadingIcon == null
              ? const EdgeInsetsDirectional.only(start: 16, top: 15, bottom: 15)
              : const EdgeInsets.symmetric(vertical: 15),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          errorStyle: const TextStyle(height: 1, fontSize: 12),
        ),
      ),
    );
  }
}
