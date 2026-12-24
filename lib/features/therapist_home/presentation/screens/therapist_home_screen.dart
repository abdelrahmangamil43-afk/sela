import 'package:material_ui/material_ui.dart';

import '../../../therapist_auth/presentation/therapist_auth_palette.dart';
import '../../../therapist_chat/presentation/screens/therapist_chat_screen.dart';
import '../../../therapist_shared/presentation/widgets/therapist_bottom_navigation.dart';
import '../../domain/therapist_linked_children.dart';
import '../widgets/therapist_summary_card.dart';
import '../../therapist_home_assets.dart';
import '../widgets/linked_child_tile.dart';
import '../../../therapist_children/presentation/screens/therapist_child_details_screen.dart';
import '../../../therapist_children/presentation/screens/therapist_children_screen.dart';

class TherapistHomeScreen extends StatelessWidget {
  const TherapistHomeScreen({super.key});

  void _openChildren(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            const TherapistChildrenScreen(children: therapistLinkedChildren),
      ),
    );
  }

  void _openChat(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const TherapistChatScreen()),
    );
  }

  void _openChildDetails(BuildContext context, int index) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            TherapistChildDetailsScreen(child: therapistLinkedChildren[index]),
      ),
    );
  }

  void _showDemoMessage(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Demo only — no backend is connected.')),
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
                    TherapistSummaryCard(
                      onNotificationTap: () => _showDemoMessage(context),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 48,
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Linked children',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                color: Colors.black,
                                fontSize: 20,
                                height: 1.2,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () => _openChildren(context),
                            style: TextButton.styleFrom(
                              foregroundColor: TherapistAuthPalette.primary,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text(
                              'View All',
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 18,
                                height: 32 / 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    LinkedChildTile(
                      avatarAsset: TherapistHomeAssets.youssefAvatar,
                      name: 'Youssef Ahmed',
                      status: 'Home active',
                      onTap: () => _openChildDetails(context, 0),
                      avatarTopOffset: -9.23,
                    ),
                    const SizedBox(height: 16),
                    LinkedChildTile(
                      avatarAsset: TherapistHomeAssets.mariamAvatar,
                      name: 'Mariam Khaled',
                      status: 'Updated 2 days ago',
                      onTap: () => _openChildDetails(context, 1),
                      useCover: true,
                    ),
                  ],
                ),
              ),
            ),
            TherapistBottomNavigation(
              selectedItem: 'Home',
              onDemoTap: _showDemoMessage,
              onChildrenTap: () => _openChildren(context),
              onChatTap: () => _openChat(context),
            ),
          ],
        ),
      ),
    );
  }
}
