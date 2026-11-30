import 'package:flutter/material.dart';

import 'komponen/kartu.dart';

class BarisLhr {
  const BarisLhr(this.label, this.nilai);

  final String label;
  final String nilai;
}

class KendaraanLhrTampilan {
  const KendaraanLhrTampilan({required this.judul, required this.baris});

  final String judul;
  final List<BarisLhr> baris;
}

class HasilLhrTampilan extends StatelessWidget {
  const HasilLhrTampilan({
    super.key,
    required this.namaJalan,
    required this.parameter,
    required this.ringkasan,
    required this.rumus,
    required this.kendaraan,
  });

  final String namaJalan;
  final List<BarisLhr> parameter;
  final List<BarisLhr> ringkasan;
  final List<String> rumus;
  final List<KendaraanLhrTampilan> kendaraan;

  Widget _baris(BarisLhr b) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(b.label)),
          Text(b.nilai, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _kendaraanKartu(KendaraanLhrTampilan k) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(k.judul, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            for (final b in k.baris) _baris(b),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hasil LHR dan CESA')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(namaJalan, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Kartu(
            judul: 'Parameter',
            isi: [for (final b in parameter) _baris(b)],
          ),
          Kartu(
            judul: 'Ringkasan',
            isi: [for (final b in ringkasan) _baris(b)],
          ),
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ExpansionTile(
              title: const Text('Rumus perhitungan'),
              childrenPadding: const EdgeInsets.all(12),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final r in rumus)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(r, style: const TextStyle(fontSize: 12)),
                  ),
              ],
            ),
          ),
          Text(
            'Per golongan kendaraan',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          for (final k in kendaraan) _kendaraanKartu(k),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
