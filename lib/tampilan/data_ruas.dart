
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

  static const Color _background = Color(0xFFF7EEE8);
  static const Color _terracotta = Color(0xFFAA5949);
  static const Color _darkBrown = Color(0xFF432D28);
  static const Color _mutedBrown = Color(0xFF94776D);
  static const Color _cardColor = Color(0xFFFFFCFA);
  static const Color _borderColor = Color(0xFFF0E2DA);

  void _ubahHl(int perubahan) {
    final nilai = double.tryParse(
      hlCtrl.text.trim().replaceAll(',', '.'),
    );

    if (nilai == null) {
      if (perubahan > 0) {
        hlCtrl.text = '1';
      }
      return;
    }

    final hasil = nilai + perubahan;

    if (hasil <= 0) return;

    hlCtrl.text = hasil == hasil.roundToDouble()
        ? hasil.toInt().toString()
        : hasil.toString().replaceAll('.', ',');

    hlCtrl.selection = TextSelection.collapsed(
      offset: hlCtrl.text.length,
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: _mutedBrown,
        fontSize: 13,
      ),
      filled: true,
      fillColor: const Color(0xFFFFFDFC),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: _terracotta,
          width: 1.2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: Colors.redAccent,
          width: 1,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: Colors.redAccent,
          width: 1,
        ),
      ),
    );
  }

  Widget _label(String teks) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        teks,
        style: const TextStyle(
          fontSize: 11,
          color: _mutedBrown,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _kartu({
    required String judul,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(23),
        border: Border.all(
          color: _borderColor,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7D5548).withValues(alpha: 0.045),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            judul,
            style: const TextStyle(
              color: _darkBrown,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }

  Widget _pilihanKelas() {
    return Row(
      children: pilihanKelas.entries.map((entry) {
        final terpilih = kelas == entry.key;

        return Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 7),
            child: GestureDetector(
              onTap: () => onKelasBerubah(entry.key),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                height: 43,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: terpilih
                      ? _terracotta
                      : const Color(0xFFFFFDFC),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: terpilih
                      ? [
                          BoxShadow(
                            color: _terracotta.withValues(alpha: 0.16),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  entry.value,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: terpilih ? Colors.white : _darkBrown,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _tombolHl({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: 39,
          height: 39,
          child: Icon(
            icon,
            color: _terracotta,
            size: 19,
          ),
        ),
      ),
    );
  }

  Widget _field({
    required String label,
    required TextEditingController controller,
    required String hint,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(label),
        TextFormField(
          controller: controller,
          validator: validator,
          style: const TextStyle(
            fontSize: 13,
            color: _darkBrown,
          ),
          decoration: _inputDecoration(hint),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: memuat
            ? const Center(
                child: CircularProgressIndicator(
                  color: _terracotta,
                ),
              )
            : Form(
                key: formKey,
                child: Column(
                  children: [
                    // HEADER
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 12, 16, 12),
                      child: Row(
                        children: [
                          Material(
                            color: const Color(0xFFFFFDFC),
                            shape: const CircleBorder(),
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () => Navigator.pop(context),
                              child: const SizedBox(
                                width: 35,
                                height: 35,
                                child: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  size: 15,
                                  color: _darkBrown,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 11),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  judul == 'Data Ruas'
                                      ? 'Data Ruas Jalan'
                                      : judul,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: _darkBrown,
                                  ),
                                ),
                                const Text(
                                  'Identitas ruas & perkerasan',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: _mutedBrown,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFFCFA),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              '01 / 04',
                              style: TextStyle(
                                fontSize: 10,
                                color: _darkBrown,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // PROGRESS BAR
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: const LinearProgressIndicator(
                          value: 0.25,
                          minHeight: 4,
                          backgroundColor: Color(0xFFE9D9D0),
                          valueColor: AlwaysStoppedAnimation(
                            _terracotta,
                          ),
                        ),
                      ),
                    ),

                    // FORM CONTENT
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(14, 17, 14, 20),
                        children: [
                          _kartu(
                            judul: 'Identitas ruas',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _field(
                                  label: 'Nama ruas jalan',
                                  controller: namaCtrl,
                                  hint: 'Masukkan nama ruas jalan',
                                  validator: validasiNama,
                                ),
                                const SizedBox(height: 17),
                                _label('Kelas jalan'),
                                _pilihanKelas(),
                              ],
                            ),
                          ),

                          const SizedBox(height: 12),

                          _kartu(
                            judul: 'Detail perkerasan',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _label(
                                  'Ketebalan lapis aspal lama (HL)',
                                ),
                                Row(
                                  children: [
                                    _tombolHl(
                                      icon: Icons.remove,
                                      onPressed: () => _ubahHl(-1),
                                    ),
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 48,
                                            child: TextFormField(
                                              controller: hlCtrl,
                                              textAlign: TextAlign.center,
                                              keyboardType:
                                                  const TextInputType
                                                      .numberWithOptions(
                                                decimal: true,
                                              ),
                                              validator: validasiHl,
                                              style: const TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.w700,
                                                color: _darkBrown,
                                              ),
                                              decoration:
                                                  const InputDecoration(
                                                border: InputBorder.none,
                                                contentPadding:
                                                    EdgeInsets.zero,
                                                errorStyle: TextStyle(
                                                  fontSize: 9,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const Text(
                                            'cm',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: _mutedBrown,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    _tombolHl(
                                      icon: Icons.add,
                                      onPressed: () => _ubahHl(1),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 19),
                                _field(
                                  label: 'Acuan (ton)',
                                  controller: bebanCtrl,
                                  hint: 'Masukkan acuan',
                                  validator: validasiBeban,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // BOTTOM BUTTON
                    Container(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                      decoration: BoxDecoration(
                        color: _background,
                        boxShadow: [
                          BoxShadow(
                            color: _darkBrown.withValues(alpha: 0.035),
                            blurRadius: 12,
                            offset: const Offset(0, -4),
                          ),
                        ],
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        height: 46,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFC07865),
                                Color(0xFF914838),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: _terracotta.withValues(alpha: 0.22),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: sedangSimpan ? null : onSimpan,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              disabledBackgroundColor:
                                  Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: sedangSimpan
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text(
                                    'Simpan & lanjut',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
