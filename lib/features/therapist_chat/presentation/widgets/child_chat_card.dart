import 'package:material_ui/material_ui.dart';

import '../../therapist_chat_assets.dart';
import 'chat_models.dart';
import 'chat_style.dart';

class ChildChatCard extends StatelessWidget {
  const ChildChatCard({
    super.key,
    required this.group,
    required this.open,
    required this.onToggle,
  });
  final ChildGroup group;
  final bool open;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(open ? 36 : 32);

    return Container(
      padding: EdgeInsets.fromLTRB(1, 0, 1, open ? 3 : 1),
      decoration: BoxDecoration(
        color: chatBorder,
        borderRadius: radius,
        boxShadow: open
            ? const [BoxShadow(color: Color(0x1C000000), blurRadius: 22.5)]
            : null,
      ),
      child: Material(
        color: Colors.white,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            _buildHeader(),
            if (open)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  children: [
                    for (final c in group.contacts) ...[
                      _buildContact(c),
                      if (c != group.contacts.last) const SizedBox(height: 16),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Material(
      color: open ? chatAccent : Colors.white,
      borderRadius: BorderRadius.circular(32),
      child: InkWell(
        borderRadius: BorderRadius.circular(32),
        onTap: onToggle,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              chatAvatar(group.avatar),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  group.name,
                  style: chatText(16, open ? Colors.white : Colors.black),
                ),
              ),
              SizedBox(
                width: 18,
                height: 18,
                child: Center(
                  child: Image.asset(
                    open
                        ? TherapistChatAssets.arrowDown
                        : TherapistChatAssets.arrowRight,
                    width: open ? 18 : 9,
                    height: open ? 9 : 18,
                  ),
                ),
              ),
              const SizedBox(width: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContact(Contact contact) {
    return InkWell(
      onTap: () {
        // TODO: open the conversation screen
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          chatAvatar(contact.avatar),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(contact.name, style: chatText(14)),
                  const SizedBox(height: 8),
                  Text(contact.role, style: chatText(14, chatMuted)),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text('Yesterday', style: chatText(14, chatMuted)),
          ),
        ],
      ),
    );
  }
}
