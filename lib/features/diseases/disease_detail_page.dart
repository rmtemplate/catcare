import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/section_header.dart';
import '../../data/services/catalog_service.dart';

class DiseaseDetailPage extends StatelessWidget {
  const DiseaseDetailPage({super.key, required this.diseaseCode});

  final String diseaseCode;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final catalog = CatalogService.instance;
    final disease = catalog.diseaseByCode(diseaseCode);

    if (disease == null) {
      return Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: AppColors.bg,
          surfaceTintColor: Colors.transparent,
          title: const Text('Detail Penyakit'),
        ),
        body: const Center(child: Text('Penyakit tidak ditemukan')),
      );
    }

    // Ambil gejala terkait (dari rule internal) tapi ditampilkan sebagai "gejala umum"
    final rules = catalog.rulesForDisease(diseaseCode);
    final symptomCodes =
        rules.isNotEmpty ? rules.first.symptomCodes : const <String>[];

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.bg,
        surfaceTintColor: Colors.transparent,
        title: Text(
          disease.name,
          style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            // ✅ Header modern (badge + deskripsi)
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.20)),
                    ),
                    child: Center(
                      child: Text(
                        disease.code,
                        style: t.titleMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          disease.name,
                          style: t.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.05,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          disease.description,
                          style: t.bodyMedium?.copyWith(
                            color: Colors.white.withOpacity(0.9),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ✅ Gejala umum (tanpa IF-THEN)
            _ModernCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    title: 'Gejala umum',
                    subtitle: 'Gejala yang sering muncul pada kondisi ini',
                  ),
                  const SizedBox(height: 12),

                  if (symptomCodes.isEmpty)
                    Text(
                      'Belum ada daftar gejala untuk penyakit ini.',
                      style: t.bodyMedium?.copyWith(color: AppColors.muted),
                    )
                  else
                    ...symptomCodes.map((code) {
                      final s = catalog.symptomByCode(code);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _SymptomTile(
                          code: code,
                          title: s?.title ?? '(Gejala $code belum didefinisikan)',
                        ),
                      );
                    }),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ✅ Tips / tindakan (user-facing)
            _ModernCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    title: 'Saran singkat',
                    subtitle: 'Apa yang sebaiknya kamu lakukan',
                  ),
                  const SizedBox(height: 12),
                  _InfoRow(
                    icon: LucideIcons.listChecks,
                    title: 'Cocokkan gejala dengan survey',
                    desc:
                        'Gunakan menu Diagnosa untuk mengecek gejala satu per satu agar hasil lebih akurat.',
                  ),
                  const SizedBox(height: 10),
                  _InfoRow(
                    icon: LucideIcons.stethoscope,
                    title: 'Konsultasi jika gejala berat',
                    desc:
                        'Jika kucing terlihat sangat lemas, tidak mau makan/minum, atau gejala memburuk, segera hubungi dokter hewan.',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ✅ Catatan penting (lebih aman untuk user)
            _ModernCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    title: 'Catatan penting',
                    subtitle: 'Untuk penggunaan yang lebih aman',
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Informasi di halaman ini bersifat edukasi dan tidak menggantikan pemeriksaan dokter hewan. '
                    'Jika kamu ragu atau kondisi kucing memburuk, sebaiknya segera konsultasi.',
                    style: t.bodyMedium?.copyWith(
                      color: AppColors.muted,
                      height: 1.35,
                    ),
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

class _SymptomTile extends StatelessWidget {
  const _SymptomTile({
    required this.code,
    required this.title,
  });

  final String code;
  final String title;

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
          child: Center(
            child: Text(
              code,
              style: t.labelSmall?.copyWith(
                fontWeight: FontWeight.w900,
                color: AppColors.accentDark,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: t.bodyMedium?.copyWith(
              color: AppColors.text,
              height: 1.3,
              fontWeight: FontWeight.w600,
            ),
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
            color: AppColors.accentSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(icon, size: 18, color: AppColors.accentDark),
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
