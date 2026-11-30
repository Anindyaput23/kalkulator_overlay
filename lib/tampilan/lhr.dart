import 'package:flutter/material.dart';

import 'komponen/kartu.dart';

class KodeLhrItem {
  const KodeLhrItem({
    required this.kode,
    required this.label,
    required this.controller,
  });

  final String kode;
  final String label;
  final TextEditingController controller;
}

class LhrTampilan extends StatelessWidget {
  const LhrTampilan({
    super.key,
    required this.memuat,
    required this.sedangHitung,
    required this.tahunCtrl,
    required this.ddCtrl,
    required this.jenisDipilih,
    required this.jenisItems,
    required this.kategoriDipilih,
    required this.kategoriItems,
    required this.lajurDipilih,
    required this.lajurItems,
    required this.kodeItems,
    required this.onJenisBerubah,
    required this.onKategoriBerubah,
    required this.onLajurBerubah,
    required this.onHitung,
  });

  final bool memuat;
  final bool sedangHitung;
  final TextEditingController tahunCtrl;
  final TextEditingController ddCtrl;

  final String jenisDipilih;
  final Map<String, String> jenisItems;

  final String kategoriDipilih;
  final Map<String, String> kategoriItems;

  final int lajurDipilih;
  final Map<int, String> lajurItems;

  final List<KodeLhrItem> kodeItems;

  final ValueChanged<String?> onJenisBerubah;
  final ValueChanged<String?> onKategoriBerubah;
  final ValueChanged<int?> onLajurBerubah;
  final VoidCallback onHitung;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LHR dan Umur Rencana')),
      body: memuat
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextField(
                  controller: tahunCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Tahun survei'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: jenisDipilih,
                  decoration: const InputDecoration(
                    labelText: 'Jenis pekerjaan',
                    helperText: 'Umur rencana dikunci sesuai jenis pekerjaan.',
                  ),
                  items: [
                    for (final e in jenisItems.entries)
                      DropdownMenuItem(value: e.key, child: Text(e.value)),
                  ],
                  onChanged: onJenisBerubah,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: kategoriDipilih,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Kategori pertumbuhan',
                    helperText:
                        'Dipilih di sini, tidak ditentukan oleh kelas jalan.',
                  ),
                  items: [
                    for (final e in kategoriItems.entries)
                      DropdownMenuItem(value: e.key, child: Text(e.value)),
                  ],
                  onChanged: onKategoriBerubah,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  initialValue: lajurDipilih,
                  decoration: const InputDecoration(
                    labelText: 'Jumlah lajur tiap arah',
                    helperText:
                        'DL diambil dari Tabel 4.2 sesuai jumlah lajur.',
                  ),
                  items: [
                    for (final e in lajurItems.entries)
                      DropdownMenuItem(value: e.key, child: Text(e.value)),
                  ],
                  onChanged: onLajurBerubah,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: ddCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'DD',
                    helperText:
                        'Nilai awal 0,5 untuk jalan dua arah. Penerapan DD dan DL menunggu persetujuan teknis (PRD 13.3).',
                  ),
                ),
                const SizedBox(height: 20),
                Kartu(
                  judul: 'LHR awal per kode (kosong dianggap 0)',
                  isi: [
                    for (final k in kodeItems)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: TextField(
                          controller: k.controller,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(labelText: k.label),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: sedangHitung ? null : onHitung,
                  child: Text(
                    sedangHitung ? 'Menghitung...' : 'Hitung overlay',
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
    );
  }
}
