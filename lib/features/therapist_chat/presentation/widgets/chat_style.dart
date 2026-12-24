import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

const chatAccent = Color(0xFF064B55);
const chatMuted = Color(0xFF888888);
const chatBorder = Color(0xFFACC3C6);

TextStyle chatText(double size, [Color color = Colors.black]) =>
    GoogleFonts.inter(
      fontSize: size,
      fontWeight: FontWeight.w500,
      height: 1.2,
      color: color,
    );

Widget chatAvatar(String path) => ClipOval(
  child: Image.asset(
    path,
    width: 50,
    height: 50,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) => Container(
      width: 50,
      height: 50,
      color: const Color(0xFFE5EFF0),
      child: const Icon(Icons.person, color: chatAccent),
    ),
  ),
);
