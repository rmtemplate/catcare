import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../app.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_logo.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top brand
              Row(
                children: [
                  const AppLogo(size: 44, withShadow: false),
                  const SizedBox(width: 10),
                  Text(
                    'CatCare',
                    style: t.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: AppColors.text,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.accentSurface,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(
                      'v1.0',
                      style: t.labelSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: AppColors.textSoft,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Hero
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.accent, AppColors.accentDark],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withOpacity(0.18),
                        blurRadius: 18,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // mini illustration
                      Align(
                        alignment: Alignment.topRight,
                        // child: Container(
                        //   width: 74,
                        //   height: 74,
                        //   decoration: BoxDecoration(
                        //     color: Colors.white.withOpacity(0.18),
                        //     borderRadius: BorderRadius.circular(24),
                        //     border: Border.all(color: Colors.white.withOpacity(0.22)),
                        //   ),
                        //   child: const Icon(
                        //     LucideIcons.cat,
                        //     color: Colors.white,
                        //     size: 34,
                        //   ),
                        // ),
                        child: AppLogo(
                          size: 74,
                          withShadow: false,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        'Pantau kondisi\nkucingmu lebih cepat.',
                        style: t.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                          height: 1.05,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Jawab pertanyaan gejala satu per satu, lalu CatCare menampilkan perkiraan kondisi yang paling sesuai.',
                        style: t.bodyMedium?.copyWith(
                          color: Colors.white.withOpacity(0.92),
                          height: 1.3,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Feature list (cards)
                      _FeatureCard(
                        icon: LucideIcons.stethoscope,
                        title: 'Diagnosa Cepat',
                        subtitle: 'Survey per gejala, ada progress & tombol Next/Back.',
                      ),
                      const SizedBox(height: 10),
                      _FeatureCard(
                        icon: LucideIcons.bookOpen,
                        title: 'Info Penyakit',
                        subtitle: 'Ringkas, mudah dibaca, dan user-friendly.',
                      ),
                      const SizedBox(height: 10),
                      _FeatureCard(
                        icon: LucideIcons.helpCircle,
                        title: 'Bantuan',
                        subtitle: 'Panduan penggunaan singkat untuk pengguna baru.',
                      ),

                      const Spacer(),

                      // Note
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.14),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: Colors.white.withOpacity(0.18)),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(LucideIcons.info, color: Colors.white, size: 18),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'CatCare bersifat edukasi. Untuk kondisi berat atau memburuk, sebaiknya konsultasi ke dokter hewan.',
                                style: t.bodySmall?.copyWith(
                                  color: Colors.white.withOpacity(0.92),
                                  height: 1.25,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // CTA
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () => Navigator.pushReplacementNamed(
                    context,
                    CatCareApp.routeHome,
                  ),
                  icon: const Icon(LucideIcons.arrowRight, size: 18),
                  label: Text(
                    'Mulai',
                    style: t.titleSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.18)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.18)),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: t.titleSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: t.bodySmall?.copyWith(
                    color: Colors.white.withOpacity(0.92),
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
