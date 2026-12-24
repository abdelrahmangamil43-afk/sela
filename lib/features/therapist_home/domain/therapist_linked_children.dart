import '../therapist_home_assets.dart';
import '../../therapist_children/domain/therapist_linked_child.dart';

const therapistLinkedChildren = <TherapistLinkedChild>[
  TherapistLinkedChild(
    name: 'Youssef Ahmed',
    status: 'Home active',
    avatarAsset: TherapistHomeAssets.youssefAvatar,
    avatarTopOffset: -9.23,
  ),
  TherapistLinkedChild(
    name: 'Mariam Khaled',
    status: 'Updated 2 days ago',
    avatarAsset: TherapistHomeAssets.mariamAvatar,
    useCover: true,
  ),
  TherapistLinkedChild(
    name: 'Sara Ali',
    status: 'Updated 2 days ago',
    avatarAsset: TherapistHomeAssets.saraAvatar,
    useCover: true,
  ),
];
