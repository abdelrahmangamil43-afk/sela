import 'package:material_ui/material_ui.dart';

import '../../../therapist_auth/presentation/therapist_auth_palette.dart';
import '../../domain/therapist_linked_child.dart';
import '../../../therapist_shared/therapist_shared_assets.dart';
import '../widgets/linked_child_tile.dart';
import '../../../therapist_shared/presentation/widgets/therapist_bottom_navigation.dart';
import 'therapist_child_details_screen.dart';
import 'therapist_add_child_screen.dart';
import '../../../therapist_home/presentation/screens/therapist_home_screen.dart';
import '../../../therapist_chat/presentation/screens/therapist_chat_screen.dart';

class TherapistChildrenScreen extends StatelessWidget {
  const TherapistChildrenScreen({required this.children, super.key});

  final List<TherapistLinkedChild> children;

  void _showDemoMessage(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Demo only — no backend is connected.')),
      );
  }

  void _openChildDetails(BuildContext context, TherapistLinkedChild child) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TherapistChildDetailsScreen(child: child),
      ),
    );
  }

  void _openAddChild(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const TherapistAddChildScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topSpacing = (56 - MediaQuery.viewPaddingOf(context).top)
        .clamp(12, 32)
        .toDouble();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(16, topSpacing, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 32,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Semantics(
                          button: true,
                          label: 'Back',
                          child: InkWell(
                            onTap: () => Navigator.of(context).maybePop(),
                            borderRadius: BorderRadius.circular(8),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Transform.scale(
                                    scaleX: -1,
                                    child: Image.asset(
                                      TherapistSharedAssets.arrowRight,
                                      width: 16,
                                      height: 16,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Text(
                                    'Back',
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      color: TherapistAuthPalette.primary,
                                      fontSize: 12,
                                      height: 1.2,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Linked children',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: Colors.black,
                        fontSize: 20,
                        height: 1.2,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 16),

                    Column(
                      children: [
                        for (
                          var index = 0;
                          index < children.length;
                          index++
                        ) ...[
                          if (index > 0) const SizedBox(height: 16),

                          LinkedChildTile(
                            avatarAsset: children[index].avatarAsset,
                            name: children[index].name,
                            status: children[index].status,
                            avatarTopOffset: children[index].avatarTopOffset,
                            useCover: children[index].useCover,
                            onTap: () =>
                                _openChildDetails(context, children[index]),
                          ),
                        ],
                      ],
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () => _openAddChild(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: TherapistAuthPalette.primary,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Add Child',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 16,
                            height: 1.2,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            TherapistBottomNavigation(
              selectedItem: 'Children',
              onDemoTap: _showDemoMessage,
              onHomeTap: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => const TherapistHomeScreen(),
                ),
              ),
              onChatTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const TherapistChatScreen(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
