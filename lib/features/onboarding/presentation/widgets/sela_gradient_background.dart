import 'package:material_ui/material_ui.dart';

import '../../../therapist_auth/presentation/therapist_auth_palette.dart';

class SelaGradientBackground extends StatelessWidget {
  const SelaGradientBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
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
      child: child,
    );
  }
}
