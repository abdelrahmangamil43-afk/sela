import 'package:material_ui/material_ui.dart';

import '../../../therapist_auth/presentation/screens/therapist_sign_in_screen.dart';
import '../../../therapist_auth/presentation/therapist_auth_palette.dart';
import '../../../child_teacher_auth/presentation/screens/child_teacher_sign_in_screen.dart';

/// "Choose Your role" screen.
/// All sizes below are written for the 390pt-wide Figma frame and multiplied by
/// [s] (screen width / 390), so the screen looks the same as the design on any phone.
class ChooseRoleScreen extends StatelessWidget {
  const ChooseRoleScreen({super.key});

  static const double _designWidth = 390;

  void _openRole(BuildContext context, _SelaRole role) {
    final Widget screen = role == _SelaRole.therapist
        ? const TherapistSignInScreen()
        : const ChildTeacherSignInScreen();
    Navigator.of(context)
        .push<void>(MaterialPageRoute<void>(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF9DB8BE),
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFBFCFC),
              Color(0xFFF1F5F5),
              Color(0xFFCBDADC),
              Color(0xFF9DB8BE),
            ],
            stops: [0.0, 0.25, 0.65, 1.0],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double width = constraints.maxWidth > 430
                  ? 430
                  : constraints.maxWidth;
              final double s = width / _designWidth;

              return Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: width,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      17 * s,
                      22 * s,
                      17 * s,
                      20 * s,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Choose Your role',
                          style: TextStyle(
                            color: TherapistAuthPalette.heading,
                            fontSize: 17 * s,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 6 * s),
                        Text(
                          'Who is signing in?',
                          style: TextStyle(
                            color: TherapistAuthPalette.subtitle,
                            fontSize: 12 * s,
                          ),
                        ),
                        SizedBox(height: 24 * s),
                        for (final role in _SelaRole.values) ...[
                          _RoleCard(
                            role: role,
                            scale: s,
                            onTap: () => _openRole(context, role),
                          ),
                          if (role != _SelaRole.values.last)
                            SizedBox(height: 16 * s),
                        ],
                        SizedBox(height: 18 * s),
                        Text(
                          'Each account has its own username and password. The parent area lives inside the child’s app behind a PIN.',
                          style: TextStyle(
                            color: const Color(0xFF7C8D90),
                            fontSize: 9 * s,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

enum _SelaRole {
  therapist('Therapist', 'lib/features/onboarding/assets/role_therapist.png'),
  child('Child', 'lib/features/onboarding/assets/role_child.png'),
  teacher('Teacher', 'lib/features/onboarding/assets/role_teacher.png');

  const _SelaRole(this.label, this.image);

  final String label;
  final String image;
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.role,
    required this.scale,
    required this.onTap,
  });

  final _SelaRole role;
  final double scale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final double s = scale;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14 * s),
      side: const BorderSide(color: Color(0xFFE4EAEA)),
    );

    return Material(
      color: Colors.white,
      shape: shape,
      elevation: 2,
      shadowColor: const Color(0x1A3E5A60),
      child: InkWell(
        onTap: onTap,
        customBorder: shape,
        child: SizedBox(
          height: 86 * s,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18 * s),
            child: Row(
              children: [
                Container(
                  width: 50 * s,
                  height: 50 * s,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFFBEBD6),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      role.image,
                      width: 50 * s,
                      height: 50 * s,
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.high,
                      semanticLabel: role.label,
                    ),
                  ),
                ),
                SizedBox(width: 12 * s),
                Expanded(
                  child: Text(
                    role.label,
                    style: TextStyle(
                      color: TherapistAuthPalette.heading,
                      fontSize: 18 * s,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: const Color(0xFF3A4A50),
                  size: 16 * s,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
