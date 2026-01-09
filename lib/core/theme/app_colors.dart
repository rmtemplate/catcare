import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Accent (Biru)
  static const seed = Color(0xFF0EA5E9); // sky-500
  static const accent = seed;
  static const accentDark = Color(0xFF0284C7); // sky-600
  static const accentSoft = Color(0xFFE0F2FE); // sky-100
  static const accentSurface = Color(0xFFF0F9FF); // sky-50

  // Base UI
  static const bg = Color(0xFFF8FAFC); // slate-50
  static const surface = Color(0xFFFFFFFF);
  static const surfaceAlt = Color(0xFFF1F5F9); // slate-100

  // Text
  static const text = Color(0xFF0F172A); // slate-900
  static const textSoft = Color(0xFF334155); // slate-700
  static const muted = Color(0xFF64748B); // slate-500

  // Borders / Dividers
  static const border = Color(0xFFE2E8F0); // slate-200
  static const divider = border;

  // Status (tetap “nuansa biru” biar konsisten)
  static const info = Color(0xFF38BDF8); // sky-400
  static const infoBg = Color(0xFFBAE6FD); // sky-200

  // Shadow helper (optional)
  static const shadow = Color(0x14000000); // black 8%
}
