import 'package:catcare/app.dart';
import 'package:catcare/core/theme/app_colors.dart';
import 'package:catcare/core/widgets/section_header.dart';
import 'package:catcare/data/models/doctor.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class DoctorBookingPage extends StatefulWidget {
  const DoctorBookingPage({super.key, required this.doctor});
  final Doctor doctor;

  @override
  State<DoctorBookingPage> createState() => _DoctorBookingPageState();
}

class _DoctorBookingPageState extends State<DoctorBookingPage> {
  DateTime? selectedDate;
  bool _submitting = false;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
      helpText: 'Pilih tanggal booking',
    );
    if (picked != null) setState(() => selectedDate = picked);
  }

  String _fmt(DateTime d) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }

  void _goHome() {
    Navigator.of(context).pushNamedAndRemoveUntil(
      CatCareApp.routeHome,
      (route) => false,
    );
  }

  Future<void> _confirmBooking() async {
    if (selectedDate == null || _submitting) return;

    setState(() => _submitting = true);

    // (Opsional) simulasi proses singkat biar terasa real
    await Future.delayed(const Duration(milliseconds: 350));

    if (!mounted) return;

    await _showBookingSuccessDialog(
      context: context,
      doctorName: widget.doctor.name,
      dateText: _fmt(selectedDate!),
      onGoHome: _goHome,
    );

    if (mounted) setState(() => _submitting = false);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final d = widget.doctor;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.bg,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'Detail Dokter',
          style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            // ✅ HERO HEADER (foto + overlay)
            _HeroDoctorHeader(doctor: d),

            const SizedBox(height: 14),

            // ✅ DETAIL / DESKRIPSI (statis)
            _ModernCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    title: 'Tentang dokter',
                    subtitle: 'Informasi singkat untuk membantu memilih',
                  ),
                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _ChipPill(icon: LucideIcons.badgeCheck, text: '${d.yearsExp} tahun pengalaman'),
                      _ChipPill(icon: LucideIcons.star, text: 'Rating ${d.rating.toStringAsFixed(1)}'),
                      _ChipPill(icon: LucideIcons.wallet, text: 'Biaya Rp${d.fee}'),
                    ],
                  ),

                  const SizedBox(height: 12),

                  _InfoRow(icon: LucideIcons.mapPin, title: 'Lokasi praktik', value: d.location),
                  const SizedBox(height: 10),
                  _InfoRow(icon: LucideIcons.stethoscope, title: 'Spesialis', value: d.specialty),

                  const SizedBox(height: 12),
                  Text(
                    // ✅ deskripsi statis (bebas kamu ubah)
                    'Dokter ini fokus pada pemeriksaan awal, penanganan keluhan umum, '
                    'dan rekomendasi tindakan lanjutan bila diperlukan. '
                    'Cocok untuk konsultasi gejala kulit, pencernaan, telinga, serta perawatan rutin.',
                    style: t.bodyMedium?.copyWith(
                      color: AppColors.muted,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ✅ BOOKING SECTION (modern)
            _ModernCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    title: 'Booking konsultasi',
                    subtitle: 'Pilih tanggal, lalu konfirmasi',
                  ),
                  const SizedBox(height: 12),

                  _DatePickerTile(
                    selectedDate: selectedDate,
                    onTap: _pickDate,
                    label: selectedDate == null ? 'Pilih tanggal booking' : _fmt(selectedDate!),
                  ),

                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.accentSurface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(LucideIcons.info, size: 18, color: AppColors.accentDark),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            selectedDate == null
                                ? 'Pilih tanggal dulu untuk melanjutkan booking.'
                                : 'Booking untuk ${d.name} pada ${_fmt(selectedDate!)}.',
                            style: t.bodySmall?.copyWith(
                              color: AppColors.textSoft,
                              height: 1.25,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: (selectedDate == null || _submitting) ? null : _confirmBooking,
                      icon: _submitting
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : const Icon(LucideIcons.checkCircle2, size: 18),
                      label: Text(
                        _submitting ? 'Memproses...' : 'Konfirmasi Booking',
                        style: t.titleSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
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

/* --------------------------- SUCCESS DIALOG --------------------------- */

Future<void> _showBookingSuccessDialog({
  required BuildContext context,
  required String doctorName,
  required String dateText,
  required VoidCallback onGoHome,
}) {
  final t = Theme.of(context).textTheme;

  return showGeneralDialog(
    context: context,
    barrierLabel: 'Booking Success',
    barrierDismissible: true,
    barrierColor: Colors.black.withOpacity(0.35),
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (_, __, ___) {
      return SafeArea(
        child: Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 18),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ✅ ilustrasi + animasi kecil
                  const _SuccessIllustration(),

                  const SizedBox(height: 12),

                  Text(
                    'Booking berhasil!',
                    style: t.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: AppColors.text,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Kamu berhasil membuat jadwal konsultasi.',
                    style: t.bodyMedium?.copyWith(color: AppColors.muted, height: 1.3),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.accentSurface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _DialogInfoRow(
                          icon: LucideIcons.user,
                          title: 'Dokter',
                          value: doctorName,
                        ),
                        const SizedBox(height: 8),
                        _DialogInfoRow(
                          icon: LucideIcons.calendar,
                          title: 'Tanggal',
                          value: dateText,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.text,
                            side: const BorderSide(color: AppColors.border),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            'Tutup',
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
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                            onGoHome();
                          },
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
          ),
        ),
      );
    },
    transitionBuilder: (_, animation, __, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.95, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}

class _DialogInfoRow extends StatelessWidget {
  const _DialogInfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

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
          ),
          child: Icon(icon, size: 16, color: AppColors.accentDark),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: t.labelLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: t.bodySmall?.copyWith(color: AppColors.muted, height: 1.25),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SuccessIllustration extends StatelessWidget {
  const _SuccessIllustration();

  @override
  Widget build(BuildContext context) {
    // animasi pop sederhana tanpa package tambahan
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.92, end: 1),
      duration: const Duration(milliseconds: 420),
      curve: Curves.elasticOut,
      builder: (_, scale, child) => Transform.scale(scale: scale, child: child),
      child: SizedBox(
        height: 96,
        width: 96,
        child: Stack(
          children: [
            // bubble dekor
            Positioned(
              right: 8,
              top: 6,
              child: _Bubble(size: 14, opacity: 0.20),
            ),
            Positioned(
              left: 10,
              top: 18,
              child: _Bubble(size: 10, opacity: 0.16),
            ),
            Positioned(
              left: 8,
              bottom: 12,
              child: _Bubble(size: 16, opacity: 0.18),
            ),
            Positioned(
              right: 10,
              bottom: 6,
              child: _Bubble(size: 10, opacity: 0.14),
            ),

            // main badge
            Center(
              child: Container(
                width: 86,
                height: 86,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.accent, AppColors.accentDark],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withOpacity(0.22),
                      blurRadius: 18,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  LucideIcons.checkCircle2,
                  color: Colors.white,
                  size: 38,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size, required this.opacity});
  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(opacity),
        border: Border.all(color: Colors.white.withOpacity(opacity + 0.08)),
      ),
    );
  }
}

/* --------------------------- UI COMPONENTS --------------------------- */

class _HeroDoctorHeader extends StatelessWidget {
  const _HeroDoctorHeader({required this.doctor});
  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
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
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.05),
                    Colors.black.withOpacity(0.55),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 14,
            right: 14,
            bottom: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.white.withOpacity(0.20)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(LucideIcons.shieldCheck, size: 16, color: Colors.white),
                      const SizedBox(width: 6),
                      Text(
                        'Dokter Spesialis',
                        style: t.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  doctor.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: t.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  doctor.specialty,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: t.bodyMedium?.copyWith(
                    color: Colors.white.withOpacity(0.92),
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

class _ChipPill extends StatelessWidget {
  const _ChipPill({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.accentSurface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.accentDark),
          const SizedBox(width: 6),
          Text(
            text,
            style: t.labelMedium?.copyWith(
              fontWeight: FontWeight.w900,
              color: AppColors.textSoft,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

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
                value,
                style: t.bodySmall?.copyWith(
                  color: AppColors.muted,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DatePickerTile extends StatelessWidget {
  const _DatePickerTile({
    required this.selectedDate,
    required this.onTap,
    required this.label,
  });

  final DateTime? selectedDate;
  final VoidCallback onTap;
  final String label;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              const Icon(LucideIcons.calendar, color: AppColors.accentDark),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: t.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: selectedDate == null ? AppColors.muted : AppColors.text,
                  ),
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
