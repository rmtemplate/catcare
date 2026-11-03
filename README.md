<p align="center">
  <img src="assets/icons/cat.svg" alt="App Logo" width="160" />
</p>
# Sistem Pakar Diagnosa Penyakit Kucing (Flutter) — Forward Chaining

Case study: [rmtemplate.com/explore/catcare](https://rmtemplate.com/explore/catcare)

Aplikasi **sistem pakar berbasis Flutter** untuk membantu pemilik kucing **mendeteksi dini** kemungkinan penyakit berdasarkan **gejala yang terlihat**, menggunakan metode **Forward Chaining (IF–THEN rules)**.

**Kata Kunci:** Aplikasi Mobile, Forward Chaining, Sistem Pakar  
**Keyword:** Mobile Apps, Forward Chaining, Expert System

---

## Deskripsi

Kucing merupakan hewan peliharaan yang umum dipelihara masyarakat, namun sering terserang penyakit yang disebabkan oleh virus, bakteri, maupun parasit. Tidak semua wilayah memiliki akses dokter hewan yang mudah, sehingga aplikasi ini membantu **diagnosa awal** berdasarkan gejala yang tampak—tanpa harus bertemu langsung dengan pakar.

Metode **Forward Chaining** bekerja dari **fakta (gejala)** menuju **kesimpulan (penyakit)** menggunakan aturan **IF–THEN**.

---

## Alur Aplikasi (User Flow)

**Splash Screen → Onboarding → Home**

Di halaman **Home** tersedia menu:
- **Diagnosa**
- **Info Penyakit**
- **Bantuan**
- **Dokter Spesialis**

Saat proses **Diagnosa** selesai (survey gejala), halaman hasil menampilkan:
- **Ringkasan gejala** yang dipilih pengguna
- **Nama penyakit** (hasil utama)
- **Kemungkinan penyakit lain** (alternatif)

---

## Fitur Utama

- ✅ Diagnosa berbasis survey gejala
- ✅ Hasil diagnosa: ringkasan gejala, penyakit utama, kemungkinan penyakit lain
- ✅ Info Penyakit (edukasi penyakit pada kucing)
- ✅ Bantuan (panduan penggunaan aplikasi)
- ✅ Dokter Spesialis (opsional: kontak/tautan konsultasi pakar)

---

## Konsep Sistem Pakar

Sistem pakar adalah sistem komputer yang menyimpan pengetahuan dari pakar untuk membantu memecahkan masalah tertentu. Sistem ini tidak sepenuhnya menggantikan pakar, tetapi dapat merepresentasikan pengetahuan pakar untuk konsultasi awal.

Komponen umum:
- **Knowledge Base**: data penyakit, gejala, dan rule (aturan)
- **Inference Engine**: mesin inferensi (Forward Chaining)
- **User Interface**: antarmuka untuk input gejala & menampilkan hasil

---

## Metode Forward Chaining

Forward chaining melakukan pencocokan fakta (gejala) terhadap rule IF–THEN.

Contoh ilustrasi sederhana:
```text
IF A = 1 AND B = 2 THEN C = 3
IF C = 3 THEN D = 4
Hasil: D = 4
```

Gambaran logika (pseudocode):
```pseudo
facts = set(gejala_dipilih_user)

matched_rules = []
for rule in rule_base:
  if rule.conditions ⊆ facts:
     matched_rules.add(rule.disease)

if matched_rules not empty:
  penyakit_utama = pilih_berdasarkan_prioritas_atau_skor(matched_rules)
  kemungkinan_lain = matched_rules - penyakit_utama
else:
  hasil = "Tidak ditemukan kesimpulan"
```

> Catatan: “Kemungkinan penyakit lain” dapat dihitung dari rule lain yang juga terpenuhi,
> atau menggunakan skor (jumlah gejala cocok / total gejala pada rule).

---

## Tech Stack

- **Flutter** (Dart)
- Target utama: **Android** (bisa diperluas ke iOS jika diperlukan)

---

## Menjalankan Project

Pastikan Flutter sudah terpasang, lalu jalankan:

```bash
flutter pub get
flutter run
```

---

## Author

- [RM Template / Reza Maulana](https://rmtemplate.com)

---

## Lisensi

Proyek ini menggunakan **MIT License** (bebas digunakan, dimodifikasi, dan didistribusikan, termasuk untuk keperluan komersial, dengan tetap menyertakan pemberitahuan lisensi).

### MIT License (Text)

MIT License

Copyright (c) 2025 RM Template/Reza Maulana

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.