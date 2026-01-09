import 'disease.dart';

class DiseaseScore {
  const DiseaseScore({
    required this.disease,
    required this.matchedCodes,
    required this.missingCodes,
    required this.score,
    required this.fullyMatched,
  });

  final Disease disease;
  final List<String> matchedCodes;
  final List<String> missingCodes;

  /// 0.0 - 1.0
  final double score;

  /// true bila semua gejala pada rule terpenuhi.
  final bool fullyMatched;
}

class DiagnosisResult {
  const DiagnosisResult({
    required this.top,
    required this.rankings,
  });

  final DiseaseScore? top;
  final List<DiseaseScore> rankings;
}
