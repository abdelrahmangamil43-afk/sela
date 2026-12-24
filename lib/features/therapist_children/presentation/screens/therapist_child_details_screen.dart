import 'package:material_ui/material_ui.dart';

import '../../domain/therapist_linked_child.dart';

class TherapistChildDetailsScreen extends StatelessWidget {
  const TherapistChildDetailsScreen({required this.child, super.key});

  final TherapistLinkedChild child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: Text(child.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(child.status),
      ),
    );
  }
}
