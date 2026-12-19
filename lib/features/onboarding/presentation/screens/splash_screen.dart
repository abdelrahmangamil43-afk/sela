import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../widgets/sela_gradient_background.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1600), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement<void, void>(
        MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SelaGradientBackground(
        child: Center(
          child: Image.asset(
            'lib/features/onboarding/assets/sela_logo_transparent.png',
            width: 210,
            height: 280,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.high,
            semanticLabel: 'Sela',
          ),
        ),
      ),
    );
  }
}
