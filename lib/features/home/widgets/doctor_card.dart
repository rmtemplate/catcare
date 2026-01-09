import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/doctor.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard({
    super.key,
    required this.doctor,
    required this.onBooking,
    this.onTap,
    this.width = 270,
    this.height = 196, // ✅ kunci tinggi agar tidak overflow di horizontal list
  });

  final Doctor doctor;
  final VoidCallback onBooking;
  final VoidCallback? onTap;

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return SizedBox(
      width: width,
      height: height, // ✅ fix height
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap ??
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Profil ${doctor.name} (belum dibuat).')),
                );
              },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _DoctorHeaderPhoto(
                  photoAsset: doctor.photoAsset,
                  name: doctor.name,
                  specialty: doctor.specialty,
                ),
                const SizedBox(height: 10),

                // ✅ area konten yang fleksibel (kalau sempit, yang terpotong di sini, bukan tombol)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _DoctorLocation(text: doctor.location),
                      const SizedBox(height: 10),
                      _DoctorMeta(
                        yearsExp: doctor.yearsExp,
                        fee: doctor.fee,
                        rating: doctor.rating,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 5),

                // ✅ tombol selalu kebagian ruang
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: onBooking,
                    icon: const Icon(LucideIcons.calendarPlus, size: 18),
                    label: Text(
                      'Booking',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: t.labelLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DoctorHeaderPhoto extends StatelessWidget {
  const _DoctorHeaderPhoto({
    required this.photoAsset,
    required this.name,
    required this.specialty,
  });

  final String photoAsset;
  final String name;
  final String specialty;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            color: AppColors.accentSoft,
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            photoAsset,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const Center(
              child: Icon(LucideIcons.imageOff, size: 18, color: AppColors.accentDark),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: t.titleSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                specialty,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: t.bodySmall?.copyWith(color: AppColors.muted),
              ),
            ],
          ),
        ),
        const Icon(LucideIcons.moreVertical, size: 18, color: AppColors.muted),
      ],
    );
  }
}

class _DoctorLocation extends StatelessWidget {
  const _DoctorLocation({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Row(
      children: [
        const Icon(LucideIcons.mapPin, size: 16, color: AppColors.muted),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: t.bodySmall?.copyWith(color: AppColors.muted),
          ),
        ),
      ],
    );
  }
}

class _DoctorMeta extends StatelessWidget {
  const _DoctorMeta({
    required this.yearsExp,
    required this.fee,
    required this.rating,
  });

  final int yearsExp;
  final int fee;
  final double rating;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Row(
      children: [
        _PillBlue(text: '$yearsExp thn'),
        const SizedBox(width: 8),
        _PillBlue(text: 'Rp${fee ~/ 1000}k'),
        const Spacer(),
        const Icon(LucideIcons.star, size: 16, color: AppColors.accentDark),
        const SizedBox(width: 4),
        Text(
          rating.toStringAsFixed(1),
          style: t.bodySmall?.copyWith(
            fontWeight: FontWeight.w900,
            color: AppColors.text,
          ),
        ),
      ],
    );
  }
}

class _PillBlue extends StatelessWidget {
  const _PillBlue({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Container(
      constraints: const BoxConstraints(maxWidth: 92), // ✅ jaga kalau teks kepanjangan
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.accentSurface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: t.labelSmall?.copyWith(
          fontWeight: FontWeight.w900,
          color: AppColors.textSoft,
        ),
      ),
    );
  }
}
