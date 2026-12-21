import 'package:material_ui/material_ui.dart';

import '../../../therapist_auth/presentation/therapist_auth_palette.dart';
import 'therapist_portrait_avatar.dart';

class LinkedChildTile extends StatelessWidget {
  const LinkedChildTile({
    required this.avatarAsset,
    required this.name,
    required this.status,
    required this.onTap,
    this.avatarTopOffset = 0,
    this.useCover = false,
    super.key,
  });

  final String avatarAsset;
  final String name;
  final String status;
  final VoidCallback? onTap;
  final double avatarTopOffset;
  final bool useCover;

  @override
  Widget build(BuildContext context) {
    const cardRadius = BorderRadius.all(Radius.circular(16));

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: cardRadius,
        border: Border(bottom: BorderSide(color: Color(0xFFD1D1D1))),
        boxShadow: [
          BoxShadow(
            color: Color(0x1C000000),
            offset: Offset.zero,
            blurRadius: 45,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: cardRadius,
        child: InkWell(
          onTap: onTap,
          customBorder: const RoundedRectangleBorder(borderRadius: cardRadius),
          child: SizedBox(
            height: 66,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  TherapistPortraitAvatar(
                    asset: avatarAsset,
                    topOffset: avatarTopOffset,
                    useCover: useCover,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Inter',
                            color: Colors.black,
                            fontSize: 16,
                            height: 1.2,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          status,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: CustomPaint(
                      size: const Size.square(24),
                      painter: _VuesaxArrowRightPainter(
                        color: TherapistAuthPalette.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _VuesaxArrowRightPainter extends CustomPainter {
  const _VuesaxArrowRightPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final arrow = Path()
      ..moveTo(14.43, 5.93)
      ..lineTo(20.5, 12)
      ..lineTo(14.43, 18.07)
      ..moveTo(3.5, 12)
      ..lineTo(20.33, 12);

    canvas.drawPath(arrow, paint);
  }

  @override
  bool shouldRepaint(_VuesaxArrowRightPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
