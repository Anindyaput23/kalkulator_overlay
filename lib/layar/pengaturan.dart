import 'package:flutter/material.dart';

import '../layanan/pengaturan.dart';
import '../tampilan/pengaturan.dart';

class PengaturanLayar extends StatelessWidget {
  const PengaturanLayar({super.key, required this.pengaturan});

  final PengaturanLayanan pengaturan;

  Future<void> _ubahUkuran(BuildContext context, int indeks) async {
    try {
      await pengaturan.ubahUkuranTeks(indeks);
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menyimpan pengaturan.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: pengaturan.ukuranTeks,
      builder: (context, indeks, _) {
        return PengaturanTampilan(
          ukuranTeks: indeks,
          onUbahUkuran: (i) => _ubahUkuran(context, i),
        );
      },
    );
  }
}
