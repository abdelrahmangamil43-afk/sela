import 'package:material_ui/material_ui.dart';

import '../therapist_auth_palette.dart';

class TherapistAuthPage extends StatelessWidget {
  const TherapistAuthPage({
    required this.title,
    required this.subtitle,
    required this.child,
    super.key,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TherapistAuthPalette.backgroundBottom,
      body: DecoratedBox(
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
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildHeader(context),
                          const SizedBox(height: 25),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: TherapistAuthPalette.heading,
                              fontSize: 20,
                              height: 1.2,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            subtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: TherapistAuthPalette.subtitle,
                              fontSize: 11,
                              height: 1.35,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 40),
                          child,
                          const Spacer(),
                        ],
                      ),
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

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: 90,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 10,
            child: Image.asset(
              'lib/features/therapist_auth/assets/sela_logo.png',
              width: 55,
              height: 73,
              fit: BoxFit.contain,
              semanticLabel: 'Sela',
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              tooltip: 'Back',
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 40, height: 44),
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 21,
                color: TherapistAuthPalette.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
