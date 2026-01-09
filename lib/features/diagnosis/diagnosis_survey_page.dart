import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/symptom.dart';
import '../../data/services/catalog_service.dart';
import '../../data/services/diagnosis_engine.dart';
import 'diagnosis_result_page.dart';

class DiagnosisSurveyPage extends StatefulWidget {
  const DiagnosisSurveyPage({super.key});

  @override
  State<DiagnosisSurveyPage> createState() => _DiagnosisSurveyPageState();
}

class _DiagnosisSurveyPageState extends State<DiagnosisSurveyPage> {
  late final PageController _controller;
  late final List<Symptom> _questions;

  // null = belum jawab, true = ya, false = tidak
  late final Map<String, bool?> _answers;

  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();

    final catalog = CatalogService.instance;
    final engine = DiagnosisEngine(catalog: catalog);

    final codes = engine.symptomCodesUsedInRules().toList()
      ..sort((a, b) => _parseSymptomNumber(a).compareTo(_parseSymptomNumber(b)));

    _questions = codes
        .map((c) => catalog.symptomByCode(c))
        .whereType<Symptom>()
        .toList(growable: false);

    _answers = {for (final s in _questions) s.code: null};
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int _parseSymptomNumber(String code) {
    final n = int.tryParse(code.replaceAll(RegExp(r'[^0-9]'), ''));
    return n ?? 9999;
  }

  bool? _currentAnswer() => _answers[_questions[_index].code];


  void _setAnswer(bool value) {
    setState(() {
      _answers[_questions[_index].code] = value;
    });
  }

  Future<void> _goTo(int newIndex) async {
    setState(() => _index = newIndex);
    await _controller.animateToPage(
      newIndex,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _next() async {
    if (_index < _questions.length - 1) {
      await _goTo(_index + 1);
    } else {
      _finish();
    }
  }

  Future<void> _back() async {
    if (_index > 0) {
      await _goTo(_index - 1);
    } else {
      Navigator.pop(context);
    }
  }

  void _finish() {
    final selected = <String>{};
    _answers.forEach((code, ans) {
      if (ans == true) selected.add(code);
    });

    final engine = DiagnosisEngine();
    final result = engine.diagnose(selected);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DiagnosisResultPage(
          selectedSymptomCodes: selected,
          result: result,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final progress = (_index + 1) / _questions.length;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.bg,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'Diagnosa',
          style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(
                          'Pertanyaan ${_index + 1}/${_questions.length}',
                          style: t.labelLarge?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: AppColors.textSoft,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${(progress * 100).round()}%',
                        style: t.labelLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: AppColors.accentSoft,
                      valueColor: const AlwaysStoppedAnimation(AppColors.accent),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            Expanded(
              child: PageView.builder(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _questions.length,
                itemBuilder: (context, pageIndex) {
                  final s = _questions[pageIndex];
                  final ans = _answers[s.code];

                  return Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                            child: Stack(
                              children: [
                                AspectRatio(
                                  aspectRatio: 16 / 9,
                                  child: Image.asset(
                                    s.imageAsset,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      // fallback kalau belum ada image
                                      return Container(
                                        color: AppColors.accentSoft,
                                        child: const Center(
                                          child: Icon(
                                            LucideIcons.imageOff,
                                            color: AppColors.accentDark,
                                            size: 36,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                Positioned(
                                  left: 12,
                                  top: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.88),
                                      borderRadius: BorderRadius.circular(999),
                                      border: Border.all(color: AppColors.border),
                                    ),
                                    child: Text(
                                      s.code,
                                      style: t.labelLarge?.copyWith(
                                        fontWeight: FontWeight.w900,
                                        color: AppColors.text,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  s.title,
                                  style: t.titleLarge?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    color: AppColors.text,
                                    height: 1.15,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Apakah kucing menunjukkan gejala ini?',
                                  style: t.bodyMedium?.copyWith(
                                    color: AppColors.muted,
                                    height: 1.3,
                                  ),
                                ),
                                const SizedBox(height: 14),

                                Row(
                                  children: [
                                    Expanded(
                                      child: _AnswerButton(
                                        text: 'Ya',
                                        icon: LucideIcons.checkCircle2,
                                        selected: ans == true,
                                        onTap: () => _setAnswer(true),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _AnswerButton(
                                        text: 'Tidak',
                                        icon: LucideIcons.xCircle,
                                        selected: ans == false,
                                        onTap: () => _setAnswer(false),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    const Icon(LucideIcons.info, size: 16, color: AppColors.muted),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Tips: pilih “Ya” hanya bila gejala terlihat jelas.',
                                        style: t.bodySmall?.copyWith(
                                          color: AppColors.muted,
                                          height: 1.3,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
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
                      onPressed: _back,
                      icon: const Icon(LucideIcons.arrowLeft, size: 18),
                      label: Text(
                        _index == 0 ? 'Home' : 'Back',
                        style: const TextStyle(fontWeight: FontWeight.w900),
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
                      onPressed: _currentAnswer() == null ? null : _next,
                      icon: Icon(
                        _index == _questions.length - 1
                            ? LucideIcons.checkCircle2
                            : LucideIcons.arrowRight,
                        size: 18,
                      ),
                      label: Text(
                        _index == _questions.length - 1 ? 'Lihat Hasil' : 'Next',
                        style: const TextStyle(fontWeight: FontWeight.w900),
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

class _AnswerButton extends StatelessWidget {
  const _AnswerButton({
    required this.text,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String text;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Material(
      color: selected ? AppColors.accent : AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: selected ? AppColors.accent : AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected ? Colors.white : AppColors.accentDark,
              ),
              const SizedBox(width: 8),
              Text(
                text,
                style: t.labelLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: selected ? Colors.white : AppColors.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
