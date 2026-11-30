import 'package:flutter/material.dart';

/// Satu baris label dan nilai, sudah berupa teks.
class BarisHasil {
  const BarisHasil(this.label, this.nilai);

  final String label;
  final String nilai;
}

/// Satu kriteria gerbang: teks dan status lolos atau tidak.
class KriteriaHasil {
  const KriteriaHasil(this.label, this.ok);

  final String label;
  final bool ok;
}

/// Tahapan satu STA, seluruh nilai sudah diformat.
class TahapanTitikHasil {
  const TahapanTitikHasil({
    required this.sta,
    required this.langkah,
    required this.diteruskan,
  });

  final String sta;
  final List<LangkahHasil> langkah;
  final bool diteruskan;
}

class LangkahHasil {
  const LangkahHasil({
    required this.judul,
    required this.nilai,
    required this.rumus,
  });

  final String judul;
  final String nilai;
  final String rumus;
}

class HasilBenkelmanTampilan extends StatelessWidget {
  const HasilBenkelmanTampilan({
    super.key,
    required this.namaJalan,
    required this.ringkasan,
    required this.kriteria,
    required this.lolos,
    required this.tahapan,
    required this.rumusStatistik,
    required this.rumusDwakil,
    required this.onDetailRuas,
    required this.onLanjutLhr,
    required this.onKembali,
  });

  final String namaJalan;
  final List<BarisHasil> ringkasan;
  final List<KriteriaHasil> kriteria;
  final bool lolos;
  final List<TahapanTitikHasil> tahapan;
  final String rumusStatistik;
  final String rumusDwakil;
  final VoidCallback onDetailRuas;
  final VoidCallback? onLanjutLhr;
  final VoidCallback onKembali;

  Widget _baris(BarisHasil b) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(b.label)),
          Text(b.nilai, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _kriteriaBaris(KriteriaHasil k) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            k.ok ? Icons.check_circle : Icons.cancel,
            color: k.ok ? Colors.green : Colors.red,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(k.label)),
        ],
      ),
    );
  }

  Widget _langkah(LangkahHasil l) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.judul)),
              Text(
                l.nilai,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          Text(l.rumus, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }

  Widget _rumus(String judul, String isi) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(judul, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(isi, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _tahapanTitik(TahapanTitikHasil t) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'STA ${t.sta}',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            for (final l in t.langkah) _langkah(l),
            if (!t.diteruskan)
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Text(
                  'TL di luar 20–70 °C. Ft tidak dihitung. Titik tidak diteruskan.',
                  style: TextStyle(color: Colors.red),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(namaJalan, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: [for (final b in ringkasan) _baris(b)]),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [for (final k in kriteria) _kriteriaBaris(k)],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: lolos ? Colors.green.shade100 : Colors.red.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            lolos
                ? 'Semua kriteria terpenuhi. Lanjut ke perhitungan LHR.'
                : 'Berhenti di Benkelman. Perbaiki data titik BB, LHR tidak dihitung.',
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ExpansionTile(
            title: const Text('Rumus dan tahapan perhitungan'),
            childrenPadding: const EdgeInsets.all(12),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _rumus('Statistik', rumusStatistik),
              _rumus('Dwakil', rumusDwakil),
              const SizedBox(height: 8),
              Text('Per STA', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 6),
              for (final t in tahapan) _tahapanTitik(t),
            ],
          ),
        ),
        OutlinedButton(
          onPressed: onDetailRuas,
          child: const Text('Detail data ruas'),
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: onLanjutLhr,
          child: const Text('Lanjut ke LHR'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(onPressed: onKembali, child: const Text('Kembali')),
        const SizedBox(height: 16),
      ],
    );
  }
}
