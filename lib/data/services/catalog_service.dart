import 'package:flutter/material.dart';

import '../models/disease.dart';
import '../models/symptom.dart';
import '../models/rule.dart';
import '../models/doctor.dart';

class CatalogService {
  CatalogService._();

  static final instance = CatalogService._();

  // =========================
  // Penyakit
  // =========================
  final List<Disease> diseases = const [
    Disease(
      code: 'P1',
      name: 'Scabies',
      description:
          'Infeksi tungau pada kulit yang menyebabkan gatal hebat, kerak, dan kerontokan bulu. '
          'Umumnya butuh pemeriksaan dokter hewan untuk memastikan dan terapi antiparasit.',
    ),
    Disease(
      code: 'P2',
      name: 'Otitis',
      description:
          'Peradangan/infeksi pada telinga (bagian luar/tengah/dalam). Gejala sering berupa gatal, bau, cairan, '
          'hingga kepala miring. Penanganan biasanya meliputi pembersihan dan obat sesuai penyebab.',
    ),
    Disease(
      code: 'P3',
      name: 'Cacingan',
      description:
          'Infeksi cacing usus yang bisa menyebabkan diare, badan lemah, perut buncit, dan kadang terlihat cacing '
          'pada feses atau muntah. Pencegahan rutin dengan obat cacing sangat membantu.',
    ),
    Disease(
      code: 'P4',
      name: 'Ringworm',
      description:
          'Infeksi jamur pada kulit yang menimbulkan kebotakan berbentuk lingkaran, kulit bersisik, dan gatal. '
          'Bersifat zoonosis (bisa menular ke manusia) sehingga kebersihan dan terapi jamur penting.',
    ),
    Disease(
      code: 'P5',
      name: 'Rabies',
      description:
          'Penyakit virus yang menyerang sistem saraf dan sangat berbahaya. Gejala dapat berupa perubahan perilaku, '
          'agresif/sensitif, gelisah, lemah, hingga gangguan menelan. Segera konsultasi dokter hewan bila dicurigai.',
    ),
  ];

  // =========================
  // Gejala (G1..G18 dari soal + G19 karena rule memakainya)
  // =========================
  final List<Symptom> symptoms = const [
    Symptom(
      code: 'G1',
      title: 'Bulu rontok hingga botak',
      icon: Icons.content_cut,
      imageAsset: 'assets/images/symptoms/g1.jpg',
    ),
    Symptom(
      code: 'G2',
      title: 'Kerak di sekitar telinga',
      icon: Icons.hearing,
      imageAsset: 'assets/images/symptoms/g2.jpg',
    ),
    Symptom(
      code: 'G3',
      title: 'Kulit bersisi / bersisik',
      icon: Icons.texture,
      imageAsset: 'assets/images/symptoms/g3.jpg',
    ),
    Symptom(
      code: 'G4',
      title: 'Gatal di sekitar telinga',
      icon: Icons.earbuds,
      imageAsset: 'assets/images/symptoms/g4.jpg',
    ),
    Symptom(
      code: 'G5',
      title: 'Sering menggelengkan kepala',
      icon: Icons.sync,
      imageAsset: 'assets/images/symptoms/g5.jpg',
    ),
    Symptom(
      code: 'G6',
      title: 'Menggaruk telinga hingga luka',
      icon: Icons.pan_tool_alt,
      imageAsset: 'assets/images/symptoms/g6.webp',
    ),
    Symptom(
      code: 'G7',
      title: 'Cairan di telinga berbau tak sedap',
      icon: Icons.waves,
      imageAsset: 'assets/images/symptoms/g7.jpg',
    ),
    Symptom(
      code: 'G8',
      title: 'Kepala miring, tidak bisa berjalan lurus',
      icon: Icons.directions_walk,
      imageAsset: 'assets/images/symptoms/g8.jpg',
    ),
    Symptom(
      code: 'G9',
      title: 'Kurus tapi perut buncit',
      icon: Icons.monitor_weight,
      imageAsset: 'assets/images/symptoms/g9.jpg',
    ),
    Symptom(
      code: 'G10',
      title: 'Diare',
      icon: Icons.water_drop,
      imageAsset: 'assets/images/symptoms/g10.webp',
    ),
    Symptom(
      code: 'G11',
      title: 'Ada cacing pada kotoran atau saat muntah',
      icon: Icons.bug_report,
      imageAsset: 'assets/images/symptoms/g11.jpg',
    ),
    Symptom(
      code: 'G12',
      title: 'Kebotakan berbentuk lingkaran',
      icon: Icons.circle_outlined,
      imageAsset: 'assets/images/symptoms/g12.jpg',
    ),
    Symptom(
      code: 'G13',
      title: 'Sering menggaruk badan',
      icon: Icons.back_hand,
      imageAsset: 'assets/images/symptoms/g13.jpg',
    ),
    Symptom(
      code: 'G14',
      title: 'Agresif',
      icon: Icons.flash_on,
      imageAsset: 'assets/images/symptoms/g14.webp',
    ),
    Symptom(
      code: 'G15',
      title: 'Sensitif',
      icon: Icons.sensors,
      imageAsset: 'assets/images/symptoms/g15.jpg',
    ),
    Symptom(
      code: 'G16',
      title: 'Tidak nafsu makan',
      icon: Icons.no_food,
      imageAsset: 'assets/images/symptoms/g16.jpg',
    ),
    Symptom(
      code: 'G17',
      title: 'Gelisah',
      icon: Icons.psychology_alt,
      imageAsset: 'assets/images/symptoms/g17.jpg',
    ),
    Symptom(
      code: 'G18',
      title: 'Badan lemah',
      icon: Icons.battery_alert,
      imageAsset: 'assets/images/symptoms/g18.jpg',
    ),
    Symptom(
      code: 'G19',
      title: 'Muntah',
      icon: Icons.sick,
      imageAsset: 'assets/images/symptoms/g19.jpg',
    ),

  ];

  // =========================
  // Rule Base (sesuai soal)
  // =========================
  final List<Rule> rules = const [
    Rule(id: 1, symptomCodes: ['G1', 'G2', 'G3', 'G4'], diseaseCode: 'P1'),
    Rule(id: 2, symptomCodes: ['G5', 'G6', 'G7', 'G8'], diseaseCode: 'P2'),
    Rule(id: 3, symptomCodes: ['G9', 'G10', 'G11', 'G12', 'G17', 'G19'], diseaseCode: 'P3'),
    Rule(id: 4, symptomCodes: ['G1', 'G13', 'G14'], diseaseCode: 'P4'),
    Rule(id: 5, symptomCodes: ['G15', 'G16', 'G18', 'G19'], diseaseCode: 'P5'),
  ];

  // =========================
  // Dokter Spesialis 
  // =========================
  final List<Doctor> doctors = const [
    Doctor(
      name: 'drh. Reza Maulana',
      specialty: 'Dokter Hewan (Kulit & Parasit)',
      location: 'Jakarta',
      rating: 4.8,
      yearsExp: 6,
      fee: 85000,
      photoAsset: 'assets/images/doctors/doc_1.jpeg',
    ),
    Doctor(
      name: 'drh. Lilis Sofianingsih',
      specialty: 'Dokter Hewan (Penyakit Dalam)',
      location: 'Bandung',
      rating: 4.7,
      yearsExp: 8,
      fee: 95000,
      photoAsset: 'assets/images/doctors/doc_2.jpeg',
    ),
    Doctor(
      name: 'drh. Said Surya Darma',
      specialty: 'Dokter Hewan (Telinga & Infeksi)',
      location: 'Surabaya',
      rating: 4.9,
      yearsExp: 7,
      fee: 100000,
      photoAsset: 'assets/images/doctors/doc_3.jpeg',
    ),
    Doctor(
      name: 'drh. Rahmat Awaludin',
      specialty: 'Dokter Hewan (Darurat & Vaksin)',
      location: 'Yogyakarta',
      rating: 4.6,
      yearsExp: 5,
      fee: 75000,
      photoAsset: 'assets/images/doctors/doc_4.jpeg',
    ),
    Doctor(
      name: 'drh. Renisya Marsya Hari',
      specialty: 'Dokter Hewan (Zoonosis)',
      location: 'Semarang',
      rating: 4.7,
      yearsExp: 9,
      fee: 110000,
      photoAsset: 'assets/images/doctors/doc_5.jpeg',
    ),
  ];

  Disease? diseaseByCode(String code) {
    for (final d in diseases) {
      if (d.code == code) return d;
    }
    return null;
  }

  Symptom? symptomByCode(String code) {
    for (final s in symptoms) {
      if (s.code == code) return s;
    }
    return null;
  }

  List<Rule> rulesForDisease(String diseaseCode) =>
      rules.where((r) => r.diseaseCode == diseaseCode).toList(growable: false);
}
