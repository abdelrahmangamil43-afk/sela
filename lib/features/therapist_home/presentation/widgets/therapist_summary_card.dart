import 'package:material_ui/material_ui.dart';

import '../../../therapist_auth/presentation/therapist_auth_palette.dart';
import '../../therapist_home_assets.dart';
import 'therapist_portrait_avatar.dart';

class TherapistSummaryCard extends StatelessWidget {
  const TherapistSummaryCard({required this.onNotificationTap, super.key});

  final VoidCallback onNotificationTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: TherapistAuthPalette.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const TherapistPortraitAvatar(
                asset: TherapistHomeAssets.therapistAvatar,
                topOffset: -4.25,
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, Dr Nour',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: Color(0xFF888888),
                        fontSize: 14,
                        height: 1.2,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'How are you today?',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: Colors.white,
                        fontSize: 18,
                        height: 1.2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              _NotificationButton(onTap: onNotificationTap),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: const Border(
                top: BorderSide(color: Color(0xFFCDDBDD), width: 4),
                left: BorderSide(color: Color(0xFFCDDBDD), width: 2),
                right: BorderSide(color: Color(0xFFCDDBDD), width: 2),
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x1C002E59),
                  offset: Offset(0, 5),
                  blurRadius: 26.5,
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '3 Children',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.2,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Evidence review, goals and reports',
                  maxLines: 2,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color: Color(0xFF888888),
                    fontSize: 13,
                    height: 1.2,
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
      width: 40,
      height: 40,
      child: Material(
        color: const Color(0xFFCDDBDD),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: const Center(
            child: Icon(
              Icons.notifications_none_rounded,
              size: 26,
              color: TherapistAuthPalette.primary,
            ),
          ),
        ),
      ),
    );
  }
}
