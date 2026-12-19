import 'package:material_ui/material_ui.dart';

import '../therapist_auth_palette.dart';

class TherapistHomeScreen extends StatelessWidget {
  const TherapistHomeScreen({super.key});

  void _showDemoMessage(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Demo only — no backend is connected.')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _TherapistSummaryCard(onNotificationTap: _showDemoMessage),
                    const SizedBox(height: 38),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Linked children',
                            style: TextStyle(
                              color: Color(0xFF111111),
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () => _showDemoMessage(context),
                          style: TextButton.styleFrom(
                            foregroundColor: TherapistAuthPalette.primary,
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'View All',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    _ChildListTile(
                      initials: 'YA',
                      name: 'Youssef Ahmed',
                      status: 'Home active',
                      avatarColor: const Color(0xFFD8EBE9),
                      onTap: () => _showDemoMessage(context),
                    ),
                    const SizedBox(height: 14),
                    _ChildListTile(
                      initials: 'MK',
                      name: 'Mariam Khaled',
                      status: 'Updated 2 days ago',
                      avatarColor: const Color(0xFFFFE8CF),
                      onTap: () => _showDemoMessage(context),
                    ),
                  ],
                ),
              ),
            ),
            _TherapistBottomNavigation(onDemoTap: _showDemoMessage),
          ],
        ),
      ),
    );
  }
}

class _TherapistSummaryCard extends StatelessWidget {
  const _TherapistSummaryCard({required this.onNotificationTap});

  final void Function(BuildContext) onNotificationTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: TherapistAuthPalette.primary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 56,
            child: Row(
              children: [
                const _InitialAvatar(
                  initials: 'DN',
                  size: 48,
                  backgroundColor: Color(0xFFE0EEEE),
                  foregroundColor: TherapistAuthPalette.primary,
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hello, Dr Nour',
                        style: TextStyle(
                          color: Color(0xFF9ABEC2),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'How are you today?',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          height: 1.15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _NotificationButton(onTap: () => onNotificationTap(context)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(15, 15, 15, 15),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xCCFFFFFF), width: 1.4),
              borderRadius: BorderRadius.circular(17),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '3 Children',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Evidence review, goals and reports',
                  style: TextStyle(
                    color: Color(0xFF9ABEC2),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 42,
      height: 42,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Material(
            color: const Color(0xFFC8DEE0),
            shape: const CircleBorder(),
            child: InkWell(
              onTap: onTap,
              customBorder: const CircleBorder(),
              child: const Center(
                child: Icon(
                  Icons.notifications_none_rounded,
                  color: TherapistAuthPalette.primary,
                  size: 23,
                ),
              ),
            ),
          ),
          Positioned(
            top: -2,
            right: -1,
            child: Container(
              width: 19,
              height: 19,
              decoration: BoxDecoration(
                color: const Color(0xFFA83228),
                shape: BoxShape.circle,
                border: Border.all(
                  color: TherapistAuthPalette.primary,
                  width: 1,
                ),
              ),
              alignment: Alignment.center,
              child: const Text(
                '3',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  height: 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChildListTile extends StatelessWidget {
  const _ChildListTile({
    required this.initials,
    required this.name,
    required this.status,
    required this.avatarColor,
    required this.onTap,
  });

  final String initials;
  final String name;
  final String status;
  final Color avatarColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: const BorderSide(color: Color(0xFFE6E6E6)),
    );

    return Material(
      color: Colors.white,
      shape: shape,
      elevation: 1,
      shadowColor: const Color(0x12000000),
      child: InkWell(
        onTap: onTap,
        customBorder: shape,
        child: SizedBox(
          height: 66,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9),
            child: Row(
              children: [
                _InitialAvatar(
                  initials: initials,
                  size: 48,
                  backgroundColor: avatarColor,
                  foregroundColor: TherapistAuthPalette.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF111111),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        status,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF858585),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: TherapistAuthPalette.primary,
                  size: 25,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InitialAvatar extends StatelessWidget {
  const _InitialAvatar({
    required this.initials,
    required this.size,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final String initials;
  final double size;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor,
        border: Border.all(color: Colors.white, width: 1),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          color: foregroundColor,
          fontSize: size * 0.27,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _TherapistBottomNavigation extends StatelessWidget {
  const _TherapistBottomNavigation({required this.onDemoTap});

  final void Function(BuildContext) onDemoTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 10),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFE2E2E2)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 18,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: TherapistAuthPalette.primary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: _NavigationItem(
                icon: Icons.home_outlined,
                label: 'Home',
                selected: true,
              ),
            ),
          ),
          _NavigationItemButton(
            icon: Icons.sentiment_satisfied_alt_outlined,
            label: 'Children',
            flex: 4,
            onTap: () => onDemoTap(context),
          ),
          _NavigationItemButton(
            icon: Icons.forum_outlined,
            label: 'Chat',
            flex: 3,
            onTap: () => onDemoTap(context),
          ),
          _NavigationItemButton(
            icon: Icons.grid_view_rounded,
            label: 'Settings',
            flex: 4,
            onTap: () => onDemoTap(context),
          ),
        ],
      ),
    );
  }
}

class _NavigationItemButton extends StatelessWidget {
  const _NavigationItemButton({
    required this.icon,
    required this.label,
    required this.flex,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final int flex;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: _NavigationItem(icon: icon, label: label),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.icon,
    required this.label,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final color = selected ? Colors.white : const Color(0xFF888888);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 1),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 11,
            height: 1,
            fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
