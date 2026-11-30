import 'dart:math' as math;

// Rumus Benkelman Beam. 

/// Batas TL (°C) agar Ft boleh dihitung. Di luar rentang ini, titik tidak diteruskan dan tidak ada ekstrapolasi 
const double batasTlMinC = 20;
const double batasTlMaxC = 70;

/// Batas HL (cm).
const double batasHlCm = 10;

/// Batas FK (%) untuk gerbang lanjut ke LHR
const double batasFkPersen = 30;

/// Indeks kolom pada baris tabel acuan: [X, Tt 5 cm, Tb 10 cm].
const int kolomTt = 1;
const int kolomTb = 2;

/// X = Tu + Tp, tanpa pembulatan.
double hitungTuTp(double tu, double tp) => tu + tp;

/// Interpolasi linier pada tabel acuan, tanpa pembulatan.
/// Melempar ArgumentError jika x di luar rentang tabel.
/// Validasi (45–85 °C) dilakukan sebelum fungsi ini dipanggil.
double hitungInterpolasiLinier(double x, List<List<double>> tabel, int kolom) {
  if (tabel.length < 2) {
    throw ArgumentError('Tabel acuan harus berisi minimal 2 baris.');
  }
  for (var i = 0; i < tabel.length - 1; i++) {
    final x0 = tabel[i][0];
    final x1 = tabel[i + 1][0];
    if (x >= x0 && x <= x1) {
      final y0 = tabel[i][kolom];
      final y1 = tabel[i + 1][kolom];
      return y0 + (x - x0) * (y1 - y0) / (x1 - x0);
    }
  }
  throw ArgumentError('Nilai X = $x di luar tabel acuan.');
}

/// Tt pada kedalaman 5 cm, presisi penuh.
double hitungTt(double tuTp, List<List<double>> tabel6) =>
    hitungInterpolasiLinier(tuTp, tabel6, kolomTt);

/// Tb pada kedalaman 10 cm, presisi penuh.
double hitungTb(double tuTp, List<List<double>> tabel6) =>
    hitungInterpolasiLinier(tuTp, tabel6, kolomTb);

/// TL = (Tp + Tt + Tb) ÷ 3, presisi penuh.
double hitungTl(double tp, double tt, double tb) => (tp + tt + tb) / 3;

/// Ft dari TL dan HL aktual. Presisi penuh.
/// - HL < 10 cm : Rumus 8, Ft = 4,184 × TL^(−0,4025)
/// - HL ≥ 10 cm : Rumus 9, Ft = 14,785 × TL^(−0,7573)
/// Mengembalikan null jika TL di luar 20–70 °C (Ft tidak dihitung).
double? hitungFt(double tl, double hlCm) {
  if (tl < batasTlMinC || tl > batasTlMaxC) return null;
  if (hlCm < batasHlCm) {
    return 4.184 * math.pow(tl, -0.4025).toDouble();
  }
  return 14.785 * math.pow(tl, -0.7573).toDouble();
}

/// FKB-BB = 77,343 × beban^(−2,0715). Beban dalam ton.
double hitungFkbBb(double bebanTon) =>
    77.343 * math.pow(bebanTon, -2.0715).toDouble();

/// Ca dari musim. Nilai Ca diterima sebagai parameter, bukan diambil dari
double hitungCa(
  String musim, {
  required double caKemarau,
  required double caHujan,
}) {
  switch (musim) {
    case 'kemarau':
      return caKemarau;
    case 'hujan':
      return caHujan;
    default:
      throw ArgumentError('Musim tidak dikenal: $musim');
  }
}

/// dB = 2 × (d3 − d1) × Ft × Ca × FKB-BB, dalam mm.
/// d1Mm dan d3Mm sudah dalam mm, tanpa konversi.
double hitungDb({
  required double d1Mm,
  required double d3Mm,
  required double ft,
  required double ca,
  required double fkbBb,
}) =>
    2 * (d3Mm - d1Mm) * ft * ca * fkbBb;

/// Menghitung semua nilai satu titik STA.
/// Jika TL di luar 20–70 °C, [ft] dan [db] bernilai null dan [diteruskan] bernilai false. Titik seperti ini tidak masuk statistik.
({
  double tuTp,
  double tt,
  double tb,
  double tl,
  double? ft,
  double fkbBb,
  double? db,
  bool diteruskan,
}) hitungTitik({
  required double tu,
  required double tp,
  required double hlCm,
  required double d1Mm,
  required double d3Mm,
  required double bebanTon,
  required String musim,
  required List<List<double>> tabel6,
  required double caKemarau,
  required double caHujan,
}) {
  final tuTp = hitungTuTp(tu, tp);
  final tt = hitungTt(tuTp, tabel6);
  final tb = hitungTb(tuTp, tabel6);
  final tl = hitungTl(tp, tt, tb);
  final ft = hitungFt(tl, hlCm);
  final fkbBb = hitungFkbBb(bebanTon);
  final ca = hitungCa(musim, caKemarau: caKemarau, caHujan: caHujan);

  final db = ft == null
      ? null
      : hitungDb(d1Mm: d1Mm, d3Mm: d3Mm, ft: ft, ca: ca, fkbBb: fkbBb);

  return (
    tuTp: tuTp,
    tt: tt,
    tb: tb,
    tl: tl,
    ft: ft,
    fkbBb: fkbBb,
    db: db,
    diteruskan: ft != null,
  );
}

/// dR = Σ dB ÷ n, S = akar(Σ(dB − dR)² ÷ (n − 1)), FK = S ÷ dR × 100%.
/// Melempar ArgumentError jika n < 2 atau dR = 0.
({int n, double dR, double s, double fk}) hitungSegmen(List<double> dbList) {
  final n = dbList.length;
  if (n < 2) {
    throw ArgumentError('Perlu minimal 2 titik untuk menghitung segmen.');
  }

  var jumlah = 0.0;
  for (final db in dbList) {
    jumlah += db;
  }
  final dR = jumlah / n;

  if (dR == 0) {
    throw ArgumentError('dR bernilai nol, FK tidak dapat dihitung.');
  }

  var jumlahKuadrat = 0.0;
  for (final db in dbList) {
    final selisih = db - dR;
    jumlahKuadrat += selisih * selisih;
  }
  final s = math.sqrt(jumlahKuadrat / (n - 1));
  final fk = s / dR * 100;

  return (n: n, dR: dR, s: s, fk: fk);
}

/// Dwakil = dR + k × S. k dikirim dari konfigurasi (k = 2 untuk semua kelas).
double hitungDwakil(double dR, double s, double k) => dR + k * s;

/// Status FK. Batas atas bersifat inklusif.
String statusFk(double fkPersen) {
  if (fkPersen <= 10) return 'sangat_baik';
  if (fkPersen <= 20) return 'baik';
  if (fkPersen <= 30) return 'cukup_baik';
  return 'tidak_diizinkan';
}

/// Gerbang FK: lolos jika FK ≤ 30%.
bool benkelmanLolos(double fkPersen) => fkPersen <= batasFkPersen;