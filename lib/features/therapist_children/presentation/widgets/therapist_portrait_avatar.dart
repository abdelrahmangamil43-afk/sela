import 'package:material_ui/material_ui.dart';

class TherapistPortraitAvatar extends StatelessWidget {
  const TherapistPortraitAvatar({
    required this.asset,
    required this.topOffset,
    this.useCover = false,
    super.key,
  });

  final String asset;
  final double topOffset;
  final bool useCover;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox(
        width: 50,
        height: 50,
        child: useCover
            ? Image.asset(asset, fit: BoxFit.cover)
            : Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  Positioned(
                    left: 0,
                    top: topOffset,
                    width: 50,
                    height: 75,
                    child: Image.asset(asset, fit: BoxFit.fill),
                  ),
                ],
              ),
      ),
    );
  }
}
