import 'package:catcare/core/widgets/app_logo.dart';
import 'package:catcare/features/booking/doctor_booking_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../app.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/section_header.dart';
import '../../data/services/catalog_service.dart';
import 'widgets/doctor_card.dart';
import 'widgets/hero_header.dart';
import 'widgets/quick_action_card.dart';
import 'widgets/wide_action_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final catalog = CatalogService.instance;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.bg,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleSpacing: 16,

        title:  AppLogo(
          size: 44,
          withShadow: false,
        ),

        actions: [
          _AppBarIconButton(
            icon: LucideIcons.logOut,
            onTap: () => _showExitSheet(context),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            HeroHeader(
              title: 'Cek kesehatan\nkucingmu sekarang',
              subtitle:
                  'Diagnosa berbasis gejala, baca info penyakit, dan akses bantuan penggunaan.',
              onPrimaryAction: () =>
                  Navigator.pushNamed(context, CatCareApp.routeDiagnosis),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: QuickActionCard(
                    title: 'Diagnosa',
                    subtitle: 'Survey gejala',
                    icon: LucideIcons.stethoscope,
                    badgeText: 'Mulai',
                    onTap: () => Navigator.pushNamed(
                      context,
                      CatCareApp.routeDiagnosis,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: QuickActionCard(
                    title: 'Info Penyakit',
                    subtitle: 'P1–P5',
                    icon: LucideIcons.bookOpen,
                    badgeText: 'Baca',
                    onTap: () => Navigator.pushNamed(
                      context,
                      CatCareApp.routeDiseases,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            WideActionCard(
              title: 'Bantuan',
              subtitle: 'Panduan penggunaan & catatan',
              icon: LucideIcons.helpCircle,
              onTap: () =>
                  Navigator.pushNamed(context, CatCareApp.routeHelp),
            ),
            const SizedBox(height: 18),
            const SectionHeader(
              title: 'Dokter spesialis',
            ),
            const SizedBox(height: 10),

            SizedBox(
              height: 240,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: catalog.doctors.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) =>
                    DoctorCard(
                      doctor: catalog.doctors[index],
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          CatCareApp.routeDoctorDetail,
                          arguments: catalog.doctors[index],
                        );
                      },
                      onBooking: () {
                        Navigator.pushNamed(
                          context,
                          CatCareApp.routeDoctorDetail,
                          arguments: catalog.doctors[index],
                        );
                      },
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppBarIconButton extends StatelessWidget {
  const _AppBarIconButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(icon, size: 20, color: AppColors.textSoft),
        ),
      ),
    );
  }
}

void _showExitSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: false,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withOpacity(0.35),
    builder: (sheetContext) {

      return SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.accentSoft,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  LucideIcons.logOut,
                  color: AppColors.accentDark,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Keluar dari CatCare?',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: AppColors.text,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                'Aplikasi akan ditutup. Kamu yakin ingin keluar?',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.muted,
                    ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.text,
                        side: const BorderSide(color: AppColors.border),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () => Navigator.pop(sheetContext),
                      child: const Text(
                        'Batal',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(sheetContext);
                        SystemNavigator.pop();
                      },
                      child: const Text(
                        'Keluar',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
