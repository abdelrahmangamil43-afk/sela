import 'package:material_ui/material_ui.dart';

import '../../../therapist_home/domain/therapist_linked_children.dart';
import '../../../therapist_children/presentation/screens/therapist_children_screen.dart';
import '../../../therapist_home/presentation/screens/therapist_home_screen.dart';
import '../../../therapist_shared/presentation/widgets/therapist_bottom_navigation.dart';
import '../../therapist_chat_assets.dart';
import '../widgets/chat_models.dart';
import '../widgets/chat_search_field.dart';
import '../widgets/chat_style.dart';
import '../widgets/child_chat_card.dart';

const _youssefParent = Contact(
  'Sara Ahmed',
  'Parent',
  TherapistChatAssets.saraAhmed,
);
const _youssefTeacher = Contact(
  'Ms. Layla',
  'Teacher',
  TherapistChatAssets.msLayla,
);
const _mariamParent = Contact(
  'Khaled Hassan',
  'Parent',
  TherapistChatAssets.khaledHassan,
);
const _mariamTeacher = Contact(
  'Ms. Nada',
  'Teacher',
  TherapistChatAssets.msNada,
);
const _saraParent = Contact(
  'Ali Mahmoud',
  'Parent',
  TherapistChatAssets.aliMahmoud,
);
const _saraTeacher = Contact('Ms. Hana', 'Teacher', TherapistChatAssets.msHana);

const _groups = [
  ChildGroup('Youssef Ahmed', TherapistChatAssets.youssef, [
    _youssefParent,
    _youssefTeacher,
  ]),
  ChildGroup('Mariam Khaled', TherapistChatAssets.mariam, [
    _mariamParent,
    _mariamTeacher,
  ]),
  ChildGroup('Sara Ali', TherapistChatAssets.saraAli, [
    _saraParent,
    _saraTeacher,
  ]),
];

class TherapistChatScreen extends StatefulWidget {
  const TherapistChatScreen({super.key});

  @override
  State<TherapistChatScreen> createState() => _TherapistChatScreenState();
}

class _TherapistChatScreenState extends State<TherapistChatScreen> {
  final _search = TextEditingController();
  final Set<String> _expanded = {'Youssef Ahmed'};
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  bool _matches(String value) =>
      value.toLowerCase().contains(_query.toLowerCase());

  List<ChildGroup> get _visible => _groups
      .where(
        (g) =>
            _matches(g.name) ||
            g.contacts.any((c) => _matches(c.name) || _matches(c.role)),
      )
      .toList();

  void _toggle(String name) {
    setState(() {
      if (!_expanded.remove(name)) _expanded.add(name);
    });
  }

  void _replaceWith(Widget screen) {
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute<void>(builder: (_) => screen));
  }

  void _showDemoMessage(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Demo only — no backend is connected.')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final groups = _visible;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                children: [
                  Text('Chats', style: chatText(18)),
                  const SizedBox(height: 8),
                  Text(
                    'All your conversations',
                    style: chatText(13, chatMuted),
                  ),
                  const SizedBox(height: 24),
                  ChatSearchField(
                    controller: _search,
                    onChanged: (v) => setState(() => _query = v.trim()),
                  ),
                  const SizedBox(height: 24),
                  if (groups.isEmpty)
                    Text(
                      'No conversations match your search.',
                      textAlign: TextAlign.center,
                      style: chatText(13, chatMuted),
                    ),
                  for (final group in groups) ...[
                    ChildChatCard(
                      group: group,
                      open: _query.isNotEmpty || _expanded.contains(group.name),
                      onToggle: () => _toggle(group.name),
                    ),
                    const SizedBox(height: 16),
                  ],
                ],
              ),
            ),
            TherapistBottomNavigation(
              selectedItem: 'Chat',
              onDemoTap: _showDemoMessage,
              onHomeTap: () => _replaceWith(const TherapistHomeScreen()),
              onChildrenTap: () => _replaceWith(
                const TherapistChildrenScreen(
                  children: therapistLinkedChildren,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
