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
          child: Center(
            child: CustomPaint(
              size: const Size(18, 19),
              painter: _NotificationBellPainter(),
            ),
          ),
        ),
      ),
    );
  }
}

class _NotificationBellPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bell = Path()
      ..fillType = PathFillType.evenOdd
      ..moveTo(8.79331, 18.36)
      ..cubicTo(6.46331, 18.36, 4.13331, 17.99, 1.92331, 17.25)
      ..cubicTo(1.08331, 16.96, 0.443307, 16.37, 0.163307, 15.6)
      ..cubicTo(-0.126693, 14.83, -0.0266934, 13.98, 0.433307, 13.22)
      ..lineTo(1.58331, 11.31)
      ..cubicTo(1.82331, 10.91, 2.04331, 10.11, 2.04331, 9.64)
      ..lineTo(2.04331, 6.75)
      ..cubicTo(2.04331, 3.03, 5.07331, 0, 8.79331, 0)
      ..cubicTo(12.5133, 0, 15.5433, 3.03, 15.5433, 6.75)
      ..lineTo(15.5433, 9.64)
      ..cubicTo(15.5433, 10.1, 15.7633, 10.91, 16.0033, 11.32)
      ..lineTo(17.1433, 13.22)
      ..cubicTo(17.5733, 13.94, 17.6533, 14.81, 17.3633, 15.6)
      ..cubicTo(17.0733, 16.39, 16.4433, 16.99, 15.6533, 17.25)
      ..cubicTo(13.4533, 17.99, 11.1233, 18.36, 8.79331, 18.36)
      ..close()
      ..moveTo(8.79331, 1.5)
      ..cubicTo(5.90331, 1.5, 3.54331, 3.85, 3.54331, 6.75)
      ..lineTo(3.54331, 9.64)
      ..cubicTo(3.54331, 10.37, 3.24331, 11.45, 2.87331, 12.08)
      ..lineTo(1.72331, 13.99)
      ..cubicTo(1.50331, 14.36, 1.44331, 14.75, 1.57331, 15.08)
      ..cubicTo(1.69331, 15.42, 1.99331, 15.68, 2.40331, 15.82)
      ..cubicTo(6.58331, 17.22, 11.0133, 17.22, 15.1933, 15.82)
      ..cubicTo(15.5533, 15.7, 15.8333, 15.43, 15.9633, 15.07)
      ..cubicTo(16.0933, 14.71, 16.0633, 14.32, 15.8633, 13.99)
      ..lineTo(14.7133, 12.08)
      ..cubicTo(14.3333, 11.43, 14.0433, 10.36, 14.0433, 9.63)
      ..lineTo(14.0433, 6.75)
      ..cubicTo(14.0433, 3.85, 11.6933, 1.5, 8.79331, 1.5)
      ..close();

    canvas.drawPath(
      bell,
      Paint()
        ..color = const Color(0xFF064B55)
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _NotificationBellPainter oldDelegate) => false;
}
