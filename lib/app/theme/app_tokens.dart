import 'package:flutter/material.dart';

abstract final class AppTokens {
  static const Color navy = Color(0xFF173B76);
  static const Color navyDark = Color(0xFF0D244C);
  static const Color canvasLight = Color(0xFFF7F8FA);
  static const Color canvasDark = Color(0xFF10141C);
  static const Color cardLight = Color(0xFFF1F2F4);
  static const Color cardDark = Color(0xFF1C2430);
  static const Color outstanding = Color(0xFFB3261E);
  static const Color accepted = Color(0xFF087F5B);
  static const Color contested = Color(0xFF9A6700);

  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double radius12 = 12;
  static const double radius16 = 16;

  static const Duration motionFast = Duration(milliseconds: 160);
  static const Duration motionStandard = Duration(milliseconds: 260);
}
