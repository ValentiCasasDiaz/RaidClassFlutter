import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  static final title1 = GoogleFonts.cinzel(
    fontSize: 30,
    color: const Color(0xFFF3F1E8),
    fontWeight: FontWeight.w600,
    letterSpacing: 1.5,
  );

  static final inputText = GoogleFonts.montserrat(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: const Color(0xFFD8CBB3),
  );

  static final buttonText = GoogleFonts.cinzel(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    letterSpacing: 2,
    color: Colors.white,
    shadows: [
      Shadow(offset: Offset(1, 1), blurRadius: 3, color: Colors.black),
      Shadow(offset: Offset(-1, -1), blurRadius: 3, color: Colors.black),
      Shadow(offset: Offset(1, -1), blurRadius: 3, color: Colors.black),
      Shadow(offset: Offset(-1, 1), blurRadius: 3, color: Colors.black),
      Shadow(offset: Offset(2, 0), blurRadius: 3, color: Colors.black),
      Shadow(offset: Offset(-2, 0), blurRadius: 3, color: Colors.black),
      Shadow(offset: Offset(0, 2), blurRadius: 3, color: Colors.black),
      Shadow(offset: Offset(0, -2), blurRadius: 3, color: Colors.black),
    ],
  );
}
