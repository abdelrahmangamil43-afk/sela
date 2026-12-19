import 'package:material_ui/material_ui.dart';

import '../../../therapist_auth/presentation/therapist_auth_palette.dart';
import 'choose_role_screen.dart';
import '../widgets/sela_gradient_background.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  static const _pages = <_OnboardingContent>[
    _OnboardingContent(
      image: 'lib/features/onboarding/assets/onboarding_circle.png',
      title: 'One connected circle of care',
      description:
          'Home, school and therapist work together to support each child.',
    ),
    _OnboardingContent(
      image: 'lib/features/onboarding/assets/onboarding_voice.png',
      title: 'Make every voice count',
      description: 'Visual routines and Egyptian Arabic AAC support communication every day.',
    ),
    _OnboardingContent(
      image: 'lib/features/onboarding/assets/onboarding_progress.png',
      title: 'Small moments, meaningful progress',
      description: 'Share observations and let the therapist review evidence-based progress.',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _next() {
    if (_currentPage == _pages.length - 1) {
      _openRoles();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }

  void _openRoles() {
    Navigator.of(context).pushReplacement<void, void>(
      MaterialPageRoute<void>(builder: (_) => const ChooseRoleScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SelaGradientBackground(
        child: SafeArea(
          child: PageView.builder(
            controller: _pageController,
            itemCount: _pages.length,
            onPageChanged: (page) => setState(() => _currentPage = page),
            itemBuilder: (context, index) => _buildPage(_pages[index], index),
          ),
        ),
      ),
    );
  }

  Widget _buildPage(_OnboardingContent content, int index) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        final isLastPage = index == _pages.length - 1;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: height * 0.04),
              SizedBox(
                height: height * 0.32,
                child: Center(
                  child: FractionallySizedBox(
                    widthFactor: 0.9,
                    child: Image.asset(
                      content.image,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                      semanticLabel: content.title,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                content.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: const TextStyle(
                  color: TherapistAuthPalette.primary,
                  fontSize: 16,
                  height: 1.18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                content.description,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: const TextStyle(
                  color: TherapistAuthPalette.subtitle,
                  fontSize: 10,
                  height: 1.25,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 24),
              _PageIndicator(count: _pages.length, activeIndex: _currentPage),
              const Spacer(),
              if (isLastPage)
                SizedBox(
                  height: 50,
                  child: _OnboardingButton(
                    label: 'Get Started',
                    onPressed: _openRoles,
                    expanded: true,
                  ),
                )
              else
                SizedBox(
                  height: 50,
                  child: Row(
                    children: [
                      TextButton(
                        onPressed: _openRoles,
                        style: TextButton.styleFrom(
                          foregroundColor: TherapistAuthPalette.primary,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                        child: const Text(
                          'Skip',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: 170,
                        child: _OnboardingButton(
                          label: 'Next',
                          onPressed: _next,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }
}

class _OnboardingContent {
  const _OnboardingContent({
    required this.image,
    required this.title,
    required this.description,
  });

  final String image;
  final String title;
  final String description;
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({required this.count, required this.activeIndex});

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: index == activeIndex
                ? TherapistAuthPalette.primary
                : const Color(0xFFB7C9CA),
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }
}

class _OnboardingButton extends StatelessWidget {
  const _OnboardingButton({
    required this.label,
    required this.onPressed,
    this.expanded = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: expanded ? double.infinity : null,
      height: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: TherapistAuthPalette.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
