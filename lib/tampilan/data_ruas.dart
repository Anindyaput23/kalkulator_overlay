import 'package:flutter/material.dart';

class DataRuasTampilan extends StatelessWidget {
  const DataRuasTampilan({
    super.key,
    required this.judul,
    required this.formKey,
    required this.namaCtrl,
    required this.hlCtrl,
    required this.bebanCtrl,
    required this.kelas,
    required this.pilihanKelas,
    required this.memuat,
    required this.sedangSimpan,
    required this.validasiNama,
    required this.validasiHl,
    required this.validasiBeban,
    required this.onKelasBerubah,
    required this.onSimpan,
  });

  final String judul;
  final GlobalKey<FormState> formKey;
  final TextEditingController namaCtrl;
  final TextEditingController hlCtrl;
  final TextEditingController bebanCtrl;
  final String kelas;
  final Map<String, String> pilihanKelas;
  final bool memuat;
  final bool sedangSimpan;
  final String? Function(String?) validasiNama;
  final String? Function(String?) validasiHl;
  final String? Function(String?) validasiBeban;
  final ValueChanged<String?> onKelasBerubah;
  final VoidCallback onSimpan;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      body: memuat
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextFormField(
                    controller: namaCtrl,
                    decoration: const InputDecoration(labelText: 'Nama ruas'),
                    validator: validasiNama,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: kelas,
                    decoration: const InputDecoration(labelText: 'Kelas jalan'),
                    items: pilihanKelas.entries
                        .map(
                          (e) => DropdownMenuItem(
                            value: e.key,
                            child: Text(e.value),
                          ),
                        )
                        .toList(),
                    onChanged: onKelasBerubah,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: hlCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Ketebalan lapis aspal lama (HL) dalam cm',
                      helperText:
                          'Contoh: 10 atau 7,5. Tidak ada nilai default.',
                    ),
                    validator: validasiHl,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: bebanCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Beban acuan (ton)',
                      helperText: 'Isi sesuai kebutuhan. Wajib diisi.',
                    ),
                    validator: validasiBeban,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: sedangSimpan ? null : onSimpan,
                    child: Text(sedangSimpan ? 'Menyimpan...' : 'Simpan'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Lanjut ke Benkelman akan tersedia setelah data disimpan.',
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
    );
  }
}
