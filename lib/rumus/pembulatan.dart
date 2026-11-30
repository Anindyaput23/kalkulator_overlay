// Format angka untuk tampilan layar saja.

/// Mengembalikan 10 pangkat [n] sebagai double.
double _pangkat10(int n) {
  var hasil = 1.0;
  for (var i = 0; i < n; i++) {
    hasil *= 10;
  }
  return hasil;
}

/// Format angka dengan [desimal] digit di belakang koma, memakai koma.
/// Nilai NaN atau tak hingga ditampilkan sebagai '-'.
String _formatDesimal(double nilai, int desimal) {
  if (nilai.isNaN || nilai.isInfinite) return '-';
  final faktor = _pangkat10(desimal);
  final negatif = nilai < 0;
  final mutlak = negatif ? -nilai : nilai;
  // Toleransi 1e-9 agar nilai seperti 36,05 yang di float sedikit di bawah
  // 36,05 tetap dibulatkan ke atas.
  final dibulatkan = (mutlak * faktor + 0.5 + 1e-9).floorToDouble() / faktor;
  final teks = dibulatkan.toStringAsFixed(desimal).replaceAll('.', ',');
  // Nol tidak diberi tanda minus.
  return negatif && dibulatkan != 0 ? '-$teks' : teks;
}

/// Memberi titik sebagai pemisah ribuan pada teks bilangan bulat.
/// Teks boleh diawali tanda minus.
String _groupRibuan(String teks) {
  final negatif = teks.startsWith('-');
  final digits = negatif ? teks.substring(1) : teks;
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    final sisa = digits.length - i;
    if (i > 0 && sisa % 3 == 0) buffer.write('.');
    buffer.write(digits[i]);
  }
  return negatif ? '-$buffer' : buffer.toString();
}

/// Db dalam mm, 3 desimal.
String formatDb(double nilai) => _formatDesimal(nilai, 3);

/// Lendutan dalam mm, 4 desimal.
String formatLendutan(double nilai) => _formatDesimal(nilai, 4);

/// FK dalam persen, 2 desimal.
String formatFk(double nilai) => _formatDesimal(nilai, 2);

/// Ho dalam cm, 2 desimal.
String formatHo(double nilai) => _formatDesimal(nilai, 2);

/// Tt dan Tb dalam °C, 1 desimal.
String formatTt(double nilai) => _formatDesimal(nilai, 1);

/// Tb dalam °C, 2 desimal (keputusan Anda: Tb tampil 2 desimal).
String formatTb(double nilai) => _formatDesimal(nilai, 2);

/// TL dalam °C, 4 desimal.
String formatTl(double nilai) => _formatDesimal(nilai, 4);

/// Ft, 3 desimal.
String formatFt(double nilai) => _formatDesimal(nilai, 3);

/// CESA dalam bilangan bulat dengan pemisah ribuan titik, contoh 1.234.567.
String formatCesa(double nilai) => _groupRibuan(_formatDesimal(nilai, 0));
