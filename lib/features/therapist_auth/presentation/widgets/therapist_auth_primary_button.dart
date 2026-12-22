import 'package:material_ui/material_ui.dart';

import '../therapist_auth_palette.dart';

class TherapistAuthPrimaryButton extends StatelessWidget {
  const TherapistAuthPrimaryButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: onPressed == null
              ? const Color(0xFFD0D0D0)
              : TherapistAuthPalette.primary,
          foregroundColor: onPressed == null
              ? const Color(0xFF8D8D8D)
              : Colors.white,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
