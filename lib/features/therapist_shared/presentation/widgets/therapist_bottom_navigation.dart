import 'package:material_ui/material_ui.dart';

import '../../../therapist_auth/presentation/therapist_auth_palette.dart';
import '../../therapist_shared_assets.dart';

class TherapistBottomNavigation extends StatelessWidget {
  const TherapistBottomNavigation({
    required this.onDemoTap,
    this.onHomeTap,
    this.onChildrenTap,
    this.onChatTap,
    this.selectedItem = 'Home',
    super.key,
  });

  final void Function(BuildContext) onDemoTap;
  final VoidCallback? onHomeTap;
  final VoidCallback? onChildrenTap;
  final VoidCallback? onChatTap;
  final String selectedItem;

  @override
  Widget build(BuildContext context) {
    final items = <({String label, String icon, VoidCallback? onTap})>[
      (label: 'Home', icon: TherapistSharedAssets.homeIcon, onTap: onHomeTap),
      (
        label: 'Children',
        icon: TherapistSharedAssets.childrenIcon,
        onTap: onChildrenTap,
      ),
      (label: 'Chat', icon: TherapistSharedAssets.chatIcon, onTap: onChatTap),
      (label: 'Profile', icon: TherapistSharedAssets.profileIcon, onTap: null),
    ];

    return Container(
      height: 58,
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(41),
        border: Border.all(color: const Color(0xFFE7E7E7)),
        boxShadow: const [
          BoxShadow(color: Color(0x1C000000), blurRadius: 22.5),
        ],
      ),
      child: Row(
        children: [
          for (final item in items)
            Expanded(
              child: _NavigationItemButton(
                iconAsset: item.icon,
                label: item.label,
                selected: selectedItem == item.label,
                onTap: selectedItem == item.label
                    ? () {}
                    : (item.onTap ?? () => onDemoTap(context)),
              ),
            ),
        ],
      ),
    );
  }
}

class _NavigationItemButton extends StatelessWidget {
  const _NavigationItemButton({
    required this.iconAsset,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String iconAsset;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? Colors.white : const Color(0xFF888888);
    final icon = Image.asset(
      iconAsset,
      width: 20,
      height: 20,
      color: color,
      colorBlendMode: BlendMode.srcIn,
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: selected
              ? Container(
                  height: 38,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: TherapistAuthPalette.primary,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      icon,
                      const SizedBox(width: 6),
                      Text(
                        label,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          color: Colors.white,
                          fontSize: 11,
                          height: 1.2,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    icon,
                    Text(
                      label,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: color,
                        fontSize: 11,
                        height: 1.2,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
