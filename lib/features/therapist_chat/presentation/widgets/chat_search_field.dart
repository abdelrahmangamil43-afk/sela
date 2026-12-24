import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'chat_style.dart';

class ChatSearchField extends StatelessWidget {
  const ChatSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
  });
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFFD1D1D1)),
    );
    return SizedBox(
      height: 48,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: GoogleFonts.roboto(fontSize: 12, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: GoogleFonts.roboto(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: chatMuted,
          ),
          contentPadding: EdgeInsets.zero,
          enabledBorder: border,
          focusedBorder: border,
          prefixIcon: const Padding(
            padding: EdgeInsets.only(left: 16, right: 8),
            child: Icon(Icons.search, color: chatMuted),
          ),
          prefixIconConstraints: const BoxConstraints(maxHeight: 24),
          suffixIcon: controller.text.isEmpty
              ? null
              : IconButton(
                  tooltip: 'Clear search',
                  icon: const Icon(Icons.close, size: 18),
                  onPressed: () {
                    controller.clear();
                    onChanged('');
                  },
                ),
        ),
      ),
    );
  }
}
