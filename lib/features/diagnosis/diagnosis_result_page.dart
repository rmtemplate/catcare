import 'package:catcare/features/booking/doctor_booking_page.dart';
import 'package:catcare/features/home/widgets/doctor_card.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../app.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/section_header.dart';
import '../../data/models/diagnosis_result.dart';
import '../../data/models/doctor.dart';
import '../../data/services/catalog_service.dart';

class DiagnosisResultPage extends StatelessWidget {
  const DiagnosisResultPage({
    super.key,
    required this.selectedSymptomCodes,
    required this.result,
  });

  final Set<String> selectedSymptomCodes;
  final DiagnosisResult result;

  void _restartSurvey(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      CatCareApp.routeDiagnosis,
      (route) => route.settings.name == CatCareApp.routeHome,
    );
  }

  void _goHome(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      CatCareApp.routeHome,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final catalog = CatalogService.instance;
    final top = result.top;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.bg,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'Hasil Diagnosa',
          style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900),
        ),
        actions: [
          _AppBarIconButton(
            icon: LucideIcons.home,
            onTap: () => _goHome(context),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            // ✅ Hero result card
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
              child: top == null
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Belum menemukan kecocokan',
                          style: t.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Coba ulangi survey dan pilih gejala yang benar-benar terlihat pada kucing. '
                          'Jika kondisi memburuk, sebaiknya konsultasi ke dokter hewan.',
                          style: t.bodyMedium?.copyWith(
                            color: Colors.white.withOpacity(0.92),
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.accentDark,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: () => _restartSurvey(context),
                            icon: const Icon(LucideIcons.rotateCcw, size: 18),
                            label: const Text(
                              'Ulangi Survey',
                              style: TextStyle(fontWeight: FontWeight.w900),
                            ),
                          ),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _DiseaseBadge(code: top.disease.code),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                top.disease.name,
                                style: t.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  height: 1.05,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  _TopPill(
                                    icon: LucideIcons.pieChart,
                                    text: 'Kecocokan ${(top.score * 100).round()}%',
                                  ),
                                  if (top.fullyMatched)
                                    const _TopPill(
                                      icon: LucideIcons.badgeCheck,
                                      text: 'Sangat sesuai',
                                    ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                top.disease.description,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: t.bodyMedium?.copyWith(
                                  color: Colors.white.withOpacity(0.92),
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

            // ✅ Ringkasan gejala (TAMPIL TITLE BUKAN CODE)
            if (top != null) ...[
              _ModernCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(
                      title: 'Ringkasan gejala',
                      subtitle: 'Cek ulang pilihanmu agar lebih yakin',
                    ),
                    const SizedBox(height: 12),
                    _CodesWrap(
                      title: 'Gejala yang kamu pilih (Ya)',
                      codes: selectedSymptomCodes.toList()..sort(),
                      chipBg: AppColors.accentSurface,
                      chipFg: AppColors.accentDark,
                      codeToText: (c) => catalog.symptomByCode(c)?.title ?? c,
                      leadingIcon: LucideIcons.checkCircle2,
                    ),
                    const SizedBox(height: 12),
                    _CodesWrap(
                      title: 'Gejala yang mendukung hasil',
                      codes: top.matchedCodes,
                      chipBg: AppColors.accentSoft,
                      chipFg: AppColors.accentDark,
                      codeToText: (c) => catalog.symptomByCode(c)?.title ?? c,
                      leadingIcon: LucideIcons.sparkles,
                    ),
                    const SizedBox(height: 12),
                    _CodesWrap(
                      title: 'Gejala yang belum tercentang',
                      codes: top.missingCodes,
                      chipBg: AppColors.surfaceAlt,
                      chipFg: AppColors.textSoft,
                      codeToText: (c) => catalog.symptomByCode(c)?.title ?? c,
                      leadingIcon: LucideIcons.alertTriangle,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Catatan: hasil ini bersifat edukasi dan tidak menggantikan pemeriksaan dokter hewan.',
                      style: t.bodySmall?.copyWith(color: AppColors.muted, height: 1.35),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            
            const SectionHeader(
              title: 'Dokter spesialis',
              subtitle: 'Booking konsultasi untuk penanganan lebih lanjut',
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 200,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: catalog.doctors.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final d = catalog.doctors[index];
                  return DoctorCard(
                    doctor: d,
                    onBooking: () {
                      Navigator.pushNamed(
                        context,
                        CatCareApp.routeDoctorDetail,
                        arguments: d, // ✅ kirim Doctor
                      );
                    },
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        CatCareApp.routeDoctorDetail,
                        arguments: d, // ✅ kirim Doctor
                      );
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // ✅ Kemungkinan lain
            const SectionHeader(
              title: 'Kemungkinan lain',
              subtitle: 'Urutan berdasarkan tingkat kecocokan',
            ),
            const SizedBox(height: 10),
            ...result.rankings.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _RankingCard(score: item),
                )),

            const SizedBox(height: 14),

            // ✅ CTA buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.text,
                      side: const BorderSide(color: AppColors.border),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () => _restartSurvey(context),
                    icon: const Icon(LucideIcons.rotateCcw, size: 18),
                    label: const Text(
                      'Ulangi Survey',
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () => _goHome(context),
                    icon: const Icon(LucideIcons.home, size: 18),
                    label: const Text(
                      'Ke Home',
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
  }
}

class DoctorCardMini extends StatelessWidget {
  const DoctorCardMini({
    super.key,
    required this.doctor,
    required this.onBooking,
  });

  final Doctor doctor;
  final VoidCallback onBooking;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return SizedBox(
      width: 280,
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onBooking,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // foto dokter
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.asset(
                      doctor.photoAsset,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.accentSoft,
                        child: const Center(
                          child: Icon(LucideIcons.imageOff, color: AppColors.accentDark),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  doctor.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900, color: AppColors.text),
                ),
                const SizedBox(height: 2),
                Text(
                  doctor.specialty,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: t.bodySmall?.copyWith(color: AppColors.muted),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(LucideIcons.mapPin, size: 16, color: AppColors.muted),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        doctor.location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: t.bodySmall?.copyWith(color: AppColors.muted),
                      ),
                    ),
                    const Icon(LucideIcons.star, size: 16, color: AppColors.accentDark),
                    const SizedBox(width: 4),
                    Text(
                      doctor.rating.toStringAsFixed(1),
                      style: t.bodySmall?.copyWith(fontWeight: FontWeight.w900, color: AppColors.text),
                    ),
                  ],
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: onBooking,
                    icon: const Icon(LucideIcons.calendarPlus, size: 18),
                    label: const Text(
                      'Booking',
                      style: TextStyle(fontWeight: FontWeight.w900),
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

class _DiseaseBadge extends StatelessWidget {
  const _DiseaseBadge({required this.code});
  final String code;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.20)),
      ),
      child: Center(
        child: Text(
          code,
          style: t.titleMedium?.copyWith(
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _TopPill extends StatelessWidget {
  const _TopPill({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withOpacity(0.18)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            text,
            style: t.labelLarge?.copyWith(
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _RankingCard extends StatelessWidget {
  const _RankingCard({required this.score});
  final DiseaseScore score;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final pct = (score.score * 100).round();

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.accentSoft,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    score.disease.code,
                    style: t.titleSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: AppColors.accentDark,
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
                      score.disease.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: t.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Skor: $pct%${score.fullyMatched ? " • Sangat sesuai" : ""}',
                      style: t.bodySmall?.copyWith(color: AppColors.muted),
                    ),
                  ],
                ),
              ),
              const Icon(LucideIcons.chevronRight, color: AppColors.muted),
            ],
          ),
        ),
      ),
    );
  }
}

class _CodesWrap extends StatelessWidget {
  const _CodesWrap({
    required this.title,
    required this.codes,
    required this.chipBg,
    required this.chipFg,
    required this.codeToText,
    required this.leadingIcon,
  });

  final String title;
  final List<String> codes;
  final Color chipBg;
  final Color chipFg;
  final IconData leadingIcon;
  final String Function(String code) codeToText;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    if (codes.isEmpty) {
      return Text(
        '$title: -',
        style: t.bodySmall?.copyWith(color: AppColors.muted),
      );
    }

    // ✅ tampilkan title gejala (bukan kode)
    final labels = codes
        .map((c) => codeToText(c).trim())
        .where((s) => s.isNotEmpty)
        .toList()
      ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(leadingIcon, size: 18, color: AppColors.accentDark),
            const SizedBox(width: 8),
            Text(
              title,
              style: t.titleSmall?.copyWith(
                fontWeight: FontWeight.w900,
                color: AppColors.text,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final label in labels)
              Container(
                constraints: const BoxConstraints(maxWidth: 260),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: chipBg,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: t.labelLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: chipFg,
                  ),
                ),
              ),
          ],
        ),
      ],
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
