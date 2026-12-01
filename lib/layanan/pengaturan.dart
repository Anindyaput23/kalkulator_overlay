import 'package:flutter/foundation.dart';

import '../data/pengaturan_dao.dart';

const String kunciUkuranTeks = 'ukuran_teks';

/// Faktor skala teks untuk setiap pilihan: Kecil, Normal, Besar, Sangat besar.
const List<double> skalaTeks = [0.9, 1.0, 1.15, 1.3];

class PengaturanLayanan {
  PengaturanLayanan({required this.dao});

  final PengaturanDao dao;

  /// Indeks pilihan ukuran teks. Default 1 (Normal).
  final ValueNotifier<int> ukuranTeks = ValueNotifier<int>(1);

  Future<void> muat() async {
    final nilai = await dao.ambil(kunciUkuranTeks);
    final indeks = int.tryParse(nilai ?? '');
    if (indeks != null && indeks >= 0 && indeks < skalaTeks.length) {
      ukuranTeks.value = indeks;
    }
  }

  Future<void> ubahUkuranTeks(int indeks) async {
    if (indeks < 0 || indeks >= skalaTeks.length) {
      throw RangeError.index(indeks, skalaTeks);
    }
    await dao.simpan(kunciUkuranTeks, indeks.toString());
    ukuranTeks.value = indeks;
  }
}