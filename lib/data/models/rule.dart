class Rule {
  const Rule({
    required this.id,
    required this.symptomCodes,
    required this.diseaseCode,
  });

  final int id;
  final List<String> symptomCodes;
  final String diseaseCode;
}
