import 'package:material_ui/material_ui.dart';

import '../../../therapist_auth/presentation/therapist_auth_palette.dart';
import '../../therapist_home_assets.dart';

class TherapistBottomNavigation extends StatelessWidget {
  const TherapistBottomNavigation({
    required this.onDemoTap,
    this.onHomeTap,
    this.onChildrenTap,
    this.selectedItem = 'Home',
    super.key,
  });

  final void Function(BuildContext) onDemoTap;
  final VoidCallback? onHomeTap;
  final VoidCallback? onChildrenTap;
  final String selectedItem;

  @override
  Widget build(BuildContext context) {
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
      child: selectedItem == 'Home'
          ? Row(
              children: [
                const Expanded(
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: _NavigationItem(
                        iconAsset: TherapistHomeAssets.homeIcon,
                        label: 'Home',
                        selected: true,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: _NavigationItemButton(
                    iconAsset: TherapistHomeAssets.childrenIcon,
                    label: 'Children',
                    selected: false,
                    onTap: onChildrenTap ?? () => onDemoTap(context),
                  ),
                ),
                Expanded(
                  child: _NavigationItemButton(
                    iconAsset: TherapistHomeAssets.chatIcon,
                    label: 'Chat',
                    selected: false,
                    onTap: () => onDemoTap(context),
                  ),
                ),
                Expanded(
                  child: _NavigationItemButton(
                    iconAsset: TherapistHomeAssets.profileIcon,
                    label: 'Profile',
                    selected: false,
                    onTap: () => onDemoTap(context),
                  ),
                ),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _NavigationItemButton(
                  iconAsset: TherapistHomeAssets.homeIcon,
                  label: 'Home',
                  selected: false,
                  onTap: onHomeTap ?? () => onDemoTap(context),
                ),
                _NavigationItemButton(
                  iconAsset: TherapistHomeAssets.childrenIcon,
                  label: 'Children',
                  selected: selectedItem == 'Children',
                  onTap: selectedItem == 'Children'
                      ? () {}
                      : (onChildrenTap ?? () => onDemoTap(context)),
                ),
                _NavigationItemButton(
                  iconAsset: TherapistHomeAssets.chatIcon,
                  label: 'Chat',
                  selected: selectedItem == 'Chat',
                  onTap: () => onDemoTap(context),
                ),
                _NavigationItemButton(
                  iconAsset: TherapistHomeAssets.profileIcon,
                  label: 'Profile',
                  selected: selectedItem == 'Profile',
                  onTap: () => onDemoTap(context),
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Center(
        child: _NavigationItem(
          iconAsset: iconAsset,
          label: label,
          selected: selected,
        ),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.iconAsset,
    required this.label,
    this.selected = false,
  });

  final String iconAsset;
  final String label;
  final bool selected;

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

    if (selected) {
      return Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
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
      );
    }

    return Column(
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
    );
  }
}
