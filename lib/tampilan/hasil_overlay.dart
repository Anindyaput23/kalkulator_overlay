import 'package:flutter/material.dart';

import 'komponen/baris_data.dart';
import 'komponen/kartu.dart';

class HasilOverlayTampilan extends StatelessWidget {
  const HasilOverlayTampilan({
    super.key,
    required this.namaJalan,
    required this.hoTeks,
    required this.kartu,
    required this.rumusTeks,
    required this.siapCetak,
    required this.onUnduhPdf,
    required this.onSimpan,
    required this.onKembali,
    required this.kembaliLabel,
    required this.tampilkanLhr,
    required this.onLihatLhr,
    required this.onDetailRuas,
    required this.sedangPdf,
    required this.sedangSimpan,
    required this.bisaSimpan,
  });

  final String namaJalan;
  final String hoTeks;

  /// Daftar kartu: judul dan baris (label, nilai).
  final List<KartuData> kartu;

  /// Teks rumus untuk ExpansionTile.
  final List<String> rumusTeks;

  final bool siapCetak;
  final bool sedangPdf;
  final bool sedangSimpan;
  final bool bisaSimpan;
  final bool tampilkanLhr;
  final String kembaliLabel;

  final VoidCallback? onUnduhPdf;
  final VoidCallback? onSimpan;
  final VoidCallback onKembali;
  final VoidCallback onLihatLhr;
  final VoidCallback onDetailRuas;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(namaJalan, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tebal lapis tambah (Ho)',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  hoTeks,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        for (final k in kartu)
          Kartu(
            judul: k.judul,
            isi: [for (final b in k.baris) BarisData(label: b.$1, nilai: b.$2)],
          ),
        Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            title: const Text('Rumus dan tahapan'),
            childrenPadding: const EdgeInsets.all(12),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final r in rumusTeks)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(r, style: const TextStyle(fontSize: 12)),
                ),
            ],
          ),
        ),
        OutlinedButton(
          onPressed: onDetailRuas,
          child: const Text('Detail data ruas'),
        ),
        const SizedBox(height: 8),
        if (tampilkanLhr)
          OutlinedButton(
            onPressed: onLihatLhr,
            child: const Text('Lihat hasil LHR per golongan'),
          ),
        if (tampilkanLhr) const SizedBox(height: 8),
        FilledButton(
          onPressed: siapCetak && !sedangPdf ? onUnduhPdf : null,
          child: Text(siapCetak ? 'Unduh PDF' : 'Unduh PDF (setelah Simpan)'),
        ),
        const SizedBox(height: 16),
        if (bisaSimpan)
          FilledButton(
            onPressed: sedangSimpan ? null : onSimpan,
            child: Text(sedangSimpan ? 'Menyimpan...' : 'Simpan hasil'),
          ),
        if (bisaSimpan) const SizedBox(height: 8),
        OutlinedButton(onPressed: onKembali, child: Text(kembaliLabel)),
        const SizedBox(height: 16),
      ],
    );
  }
}

/// Data satu kartu, sudah berupa teks. Dibentuk oleh layar.
class KartuData {
  const KartuData({required this.judul, required this.baris});

  final String judul;
  final List<(String, String)> baris;
}
