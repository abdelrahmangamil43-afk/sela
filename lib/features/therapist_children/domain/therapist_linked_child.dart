class TherapistLinkedChild {
  const TherapistLinkedChild({
    required this.name,
    required this.status,
    required this.avatarAsset,
    this.avatarTopOffset = 0,
    this.useCover = false,
  });

  final String name;
  final String status;
  final String avatarAsset;
  final double avatarTopOffset;
  final bool useCover;
}
