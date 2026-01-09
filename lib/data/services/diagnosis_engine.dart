import '../models/diagnosis_result.dart';
import '../models/disease.dart';
import 'catalog_service.dart';

class DiagnosisEngine {
  DiagnosisEngine({CatalogService? catalog}) : _catalog = catalog ?? CatalogService.instance;

  final CatalogService _catalog;

  DiagnosisResult diagnose(Set<String> selectedSymptomCodes) {
    final rankings = <DiseaseScore>[];

    for (final rule in _catalog.rules) {
      final disease = _catalog.diseaseByCode(rule.diseaseCode);
      if (disease == null) continue;

      final required = rule.symptomCodes.toSet();
      final matched = required.intersection(selectedSymptomCodes);
      final missing = required.difference(selectedSymptomCodes);

      final score = required.isEmpty ? 0.0 : matched.length / required.length;
      final fullyMatched = missing.isEmpty;

      rankings.add(
        DiseaseScore(
          disease: disease,
          matchedCodes: matched.toList()..sort(),
          missingCodes: missing.toList()..sort(),
          score: score,
          fullyMatched: fullyMatched,
        ),
      );
    }

    rankings.sort((a, b) {
      // 1) full match dulu
      if (a.fullyMatched != b.fullyMatched) return a.fullyMatched ? -1 : 1;
      // 2) skor tertinggi
      final s = b.score.compareTo(a.score);
      if (s != 0) return s;
      // 3) disease code
      return a.disease.code.compareTo(b.disease.code);
    });

    // Tentukan top:
    DiseaseScore? top;
    if (rankings.isNotEmpty) {
      // Kalau tidak ada yang match sama sekali (score 0), anggap tidak ada diagnosa.
      if (rankings.first.score > 0) {
        top = rankings.first;
      }
    }

    return DiagnosisResult(top: top, rankings: rankings);
  }

  /// Ambil list gejala yang terkait dengan semua rule (buat survey).
  /// Kalau mau survey semua gejala yang ada, tinggal pakai CatalogService.symptoms saja.
  Set<String> symptomCodesUsedInRules() {
    final codes = <String>{};
    for (final rule in _catalog.rules) {
      codes.addAll(rule.symptomCodes);
    }
    return codes;
  }

  Disease? diseaseByCode(String code) => _catalog.diseaseByCode(code);
}
