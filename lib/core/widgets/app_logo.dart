import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.size = 44,
    this.withShadow = true,
    this.showMark = true,
  });

  final double size;
  final bool withShadow;
  final bool showMark;

  @override
  Widget build(BuildContext context) {
    final radius = size * 0.32;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.accent, AppColors.accentDark],
        ),
        boxShadow: withShadow
            ? [
                BoxShadow(
                  color: AppColors.accent.withOpacity(0.28),
                  blurRadius: size * 0.45,
                  offset: Offset(0, size * 0.22),
                ),
              ]
            : null,
      ),
      child: Stack(
        children: [
          // bubble highlight biar modern
          Positioned(
            top: size * 0.16,
            left: size * 0.18,
            child: Container(
              width: size * 0.22,
              height: size * 0.22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.20),
              ),
            ),
          ),
          Positioned(
            bottom: size * 0.14,
            right: size * 0.14,
            child: Container(
              width: size * 0.18,
              height: size * 0.18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.14),
              ),
            ),
          ),

          // icon utama
          Center(
            child: AnimatedScale(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              scale: showMark ? 1 : 0.96,
              child: Icon(
                LucideIcons.cat,
                color: Colors.white,
                size: size * 0.52,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
