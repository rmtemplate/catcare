import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/section_header.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.bg,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'Bantuan',
          style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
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
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Panduan CatCare',
                          style: t.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Ikuti langkah singkat di bawah untuk melakukan diagnosa dan memahami hasilnya.',
                          style: t.bodyMedium?.copyWith(
                            color: Colors.white.withOpacity(0.9),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.20)),
                    ),
                    child: const Icon(
                      LucideIcons.helpCircle,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            _ModernCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  SectionHeader(
                    title: 'Cara menggunakan CatCare',
                    subtitle: 'Langkah singkat',
                  ),
                  SizedBox(height: 12),
                  _StepTile(
                    number: 1,
                    icon: LucideIcons.home,
                    title: 'Buka menu Diagnosa',
                    desc: 'Dari Home, pilih fitur Diagnosa untuk mulai.',
                  ),
                  SizedBox(height: 10),
                  _StepTile(
                    number: 2,
                    icon: LucideIcons.listChecks,
                    title: 'Jawab pertanyaan gejala',
                    desc: 'Pilih Ya/Tidak sesuai kondisi yang kamu lihat pada kucing.',
                  ),
                  SizedBox(height: 10),
                  _StepTile(
                    number: 3,
                    icon: LucideIcons.pieChart,
                    title: 'Lihat hasil diagnosa',
                    desc: 'Tekan “Lihat Hasil” untuk melihat perkiraan penyakit & kecocokan gejala.',
                  ),
                  SizedBox(height: 10),
                  _StepTile(
                    number: 4,
                    icon: LucideIcons.bookOpen,
                    title: 'Baca Info Penyakit',
                    desc: 'Pelajari ringkasan penyakit dan informasi umum terkait.',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            _ModernCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    title: 'Catatan penting',
                    subtitle: 'Untuk penggunaan yang lebih aman',
                  ),
                  const SizedBox(height: 12),
                  _InfoRow(
                    icon: LucideIcons.shieldAlert,
                    title: 'Hasil bersifat perkiraan',
                    desc:
                        'CatCare membantu memberikan gambaran awal berdasarkan gejala yang kamu pilih.',
                  ),
                  const SizedBox(height: 10),
                  _InfoRow(
                    icon: LucideIcons.stethoscope,
                    title: 'Tetap konsultasi dokter hewan',
                    desc:
                        'Jika kondisi kucing memburuk, segera hubungi dokter hewan terdekat.',
                  ),
                  const SizedBox(height: 10),
                  _InfoRow(
                    icon: LucideIcons.heartPulse,
                    title: 'Perhatikan tanda darurat',
                    desc:
                        'Kondisi seperti lemas berat, agresif ekstrem, atau tidak mau makan lama perlu penanganan cepat.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModernCard extends StatelessWidget {
  const _ModernCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({
    required this.number,
    required this.icon,
    required this.title,
    required this.desc,
  });

  final int number;
  final IconData icon;
  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppColors.accentSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Center(
            child: Text(
              number.toString(),
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                color: AppColors.accentDark,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // icon chip
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppColors.accentSurface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(icon, size: 18, color: AppColors.accentDark),
        ),
        const SizedBox(width: 12),

        // text
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: t.titleSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: t.bodySmall?.copyWith(
                  color: AppColors.muted,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.title,
    required this.desc,
  });

  final IconData icon;
  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: AppColors.accentSoft,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, size: 20, color: AppColors.accentDark),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: t.titleSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: t.bodySmall?.copyWith(
                  color: AppColors.muted,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
