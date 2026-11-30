import 'package:flutter/material.dart';

import 'komponen/kartu.dart';

/// Isian satu kartu titik. Controller dikelola layar, tampilan hanya menampilkan.
class FormTitikData {
  const FormTitikData({
    required this.key,
    required this.staCtrl,
    required this.d1Ctrl,
    required this.d3Ctrl,
    required this.tuCtrl,
    required this.tpCtrl,
    required this.musim,
  });

  final Object key;
  final TextEditingController staCtrl;
  final TextEditingController d1Ctrl;
  final TextEditingController d3Ctrl;
  final TextEditingController tuCtrl;
  final TextEditingController tpCtrl;
  final String musim;
}

class BenkelmanTampilan extends StatelessWidget {
  const BenkelmanTampilan({
    super.key,
    required this.namaJalan,
    required this.hlTeks,
    required this.bebanTeks,
    required this.titik,
    required this.sedangHitung,
    required this.onTambahTitik,
    required this.onHapusTitik,
    required this.onMusimBerubah,
    required this.onHitung,
  });

  final String namaJalan;
  final String hlTeks;
  final String bebanTeks;
  final List<FormTitikData> titik;
  final bool sedangHitung;
  final VoidCallback onTambahTitik;
  final void Function(Object key) onHapusTitik;
  final void Function(Object key, String musim) onMusimBerubah;
  final VoidCallback onHitung;

  Widget _isian(
    TextEditingController c,
    String label, {
    bool angka = false,
    String? hint,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextField(
        controller: c,
        keyboardType: angka
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        decoration: InputDecoration(labelText: label, hintText: hint),
      ),
    );
  }

  Widget _kartuTitik(BuildContext context, int index, FormTitikData f) {
    return Card(
      key: ObjectKey(f.key),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Titik ${index + 1}',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                if (titik.length > 1)
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: 'Hapus titik',
                    onPressed: () => onHapusTitik(f.key),
                  ),
              ],
            ),
            _isian(f.staCtrl, 'STA (km+m)', hint: 'contoh 0+100'),
            Row(
              children: [
                Expanded(child: _isian(f.d1Ctrl, 'd1 (mm)', angka: true)),
                const SizedBox(width: 8),
                Expanded(child: _isian(f.d3Ctrl, 'd3 (mm)', angka: true)),
              ],
            ),
            Row(
              children: [
                Expanded(child: _isian(f.tuCtrl, 'Tu (°C)', angka: true)),
                const SizedBox(width: 8),
                Expanded(child: _isian(f.tpCtrl, 'Tp (°C)', angka: true)),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Beban aktual (ton)',
                  helperText: 'Terkunci, mengikuti Beban acuan di Data Ruas',
                ),
                child: Text(bebanTeks),
              ),
            ),
            DropdownButtonFormField<String>(
              initialValue: f.musim,
              decoration: const InputDecoration(labelText: 'Musim'),
              items: const [
                DropdownMenuItem(
                  value: 'kemarau',
                  child: Text('Kemarau (Ca 1,20)'),
                ),
                DropdownMenuItem(
                  value: 'hujan',
                  child: Text('Hujan (Ca 0,90)'),
                ),
              ],
              onChanged: (v) => onMusimBerubah(f.key, v ?? 'kemarau'),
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
        Kartu(
          judul: namaJalan,
          isi: [
            Text('HL dari Data Ruas: $hlTeks cm'),
            const Text(
              'HL dan beban tidak diisi ulang di halaman ini.',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < titik.length; i++)
          _kartuTitik(context, i, titik[i]),
        OutlinedButton.icon(
          onPressed: onTambahTitik,
          icon: const Icon(Icons.add),
          label: const Text('Tambah titik'),
        ),
        const SizedBox(height: 24),
        FilledButton(
          onPressed: sedangHitung ? null : onHitung,
          child: Text(sedangHitung ? 'Menghitung...' : 'Hitung'),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
