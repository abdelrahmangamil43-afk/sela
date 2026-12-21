import 'package:material_ui/material_ui.dart';

import '../therapist_auth_palette.dart';

class TherapistAuthTextField extends StatelessWidget {
  const TherapistAuthTextField({
    required this.controller,
    required this.hintText,
    this.leadingIconAsset,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.onVisibilityPressed,
    super.key,
  });

  final TextEditingController controller;
  final String hintText;
  final String? leadingIconAsset;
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
        errorBuilder: (context, errorText) => Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              color: TherapistAuthPalette.errorBackground,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: TherapistAuthPalette.errorBorder),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    Icons.error_outline_rounded,
                    size: 15,
                    color: TherapistAuthPalette.error,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    errorText,
                    style: const TextStyle(
                      color: TherapistAuthPalette.error,
                      fontSize: 12,
                      height: 1.2,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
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
          errorMaxLines: 2,
          hintStyle: const TextStyle(
            wordSpacing: 0.5,
            color: TherapistAuthPalette.fieldHint,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          prefixIcon: leadingIconAsset == null
              ? null
              : Padding(
                  padding: const EdgeInsets.all(14),
                  child: Image.asset(
                    leadingIconAsset!,
                    width: 24,
                    height: 24,
                    color: TherapistAuthPalette.fieldIcon,
                    colorBlendMode: BlendMode.srcIn,
                  ),
                ),
          prefixIconConstraints: leadingIconAsset == null
              ? null
              : const BoxConstraints(minWidth: 52, minHeight: 50),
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
          contentPadding: leadingIconAsset == null
              ? const EdgeInsetsDirectional.only(start: 16, top: 15, bottom: 15)
              : const EdgeInsets.symmetric(vertical: 15),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          errorStyle: const TextStyle(height: 1.2, fontSize: 12),
        ),
      ),
    );
  }
}
