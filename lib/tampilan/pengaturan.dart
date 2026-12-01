
import 'package:flutter/material.dart';

class PengaturanTampilan extends StatefulWidget {
  const PengaturanTampilan({super.key});

  @override
  State<PengaturanTampilan> createState() =>
      _PengaturanTampilanState();
}

class _PengaturanTampilanState extends State<PengaturanTampilan> {
  // Warna utama
  static const Color cream = Color(0xFFFAF0E7);
  static const Color cardColor = Color(0xFFFFF9F3);
  static const Color terracotta = Color(0xFFAC6255);
  static const Color darkBrown = Color(0xFF39241F);
  static const Color softBrown = Color(0xFF8D756B);

  final TextEditingController namaController =
      TextEditingController(text: 'Andi');

  final TextEditingController instansiController =
      TextEditingController(text: 'CV Karya Mandiri');

  int ukuranTeks = 2;

  final List<double> ukuranFont = [
    12,
    14,
    16,
    18,
  ];

  final List<String> labelUkuran = [
    'Kecil',
    'Normal',
    'Besar',
    'Sangat besar',
  ];

  @override
  void dispose() {
    namaController.dispose();
    instansiController.dispose();
    super.dispose();
  }

  void simpanPerubahan() {
    FocusScope.of(context).unfocus();

    if (namaController.text.trim().isEmpty ||
        instansiController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nama pengguna dan instansi harus diisi.'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Perubahan berhasil disimpan.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Column(
          children: [
            // KONTEN UTAMA
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  20, 16, 20, 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    Row(
                      children: [
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          borderRadius: BorderRadius.circular(50),
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0DCD2),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new,
                              size: 17,
                              color: darkBrown,
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Pengaturan',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: darkBrown,
                                ),
                              ),
                              Text(
                                'Profil dan tampilan',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: softBrown,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Text(
                            'Akun',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: darkBrown,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    // GARIS PEMBATAS
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: terracotta,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // KARTU PROFIL
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white,
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // FOTO PROFIL DAN NAMA
                          Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: terracotta,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  namaController.text.isNotEmpty
                                      ? namaController.text
                                              .trim()
                                              .substring(0, 1)
                                              .toUpperCase() +
                                          (namaController.text
                                                      .trim()
                                                      .split(' ')
                                                      .length >
                                                  1
                                              ? namaController.text
                                                  .trim()
                                                  .split(' ')[1]
                                                  .substring(0, 1)
                                                  .toUpperCase()
                                              : '')
                                      : 'A',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 12),

                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    namaController.text,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: darkBrown,
                                    ),
                                  ),
                                  const Text(
                                    'Petugas',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: softBrown,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // INPUT NAMA
                          const Text(
                            'Nama pengguna',
                            style: TextStyle(
                              fontSize: 11,
                              color: softBrown,
                            ),
                          ),

                          const SizedBox(height: 5),

                          _inputField(
                            controller: namaController,
                            hint: 'Masukkan nama pengguna',
                            onChanged: (_) {
                              setState(() {});
                            },
                          ),

                          const SizedBox(height: 10),

                          // INPUT INSTANSI
                          const Text(
                            'Nama CV / instansi',
                            style: TextStyle(
                              fontSize: 11,
                              color: softBrown,
                            ),
                          ),

                          const SizedBox(height: 5),

                          _inputField(
                            controller: instansiController,
                            hint: 'Masukkan nama CV / instansi',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // KARTU UKURAN TEKS
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: Colors.white,
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Ukuran teks',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: darkBrown,
                                ),
                              ),

                              Text(
                                labelUkuran[ukuranTeks],
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: softBrown,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // PILIHAN UKURAN TEKS
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0E3DA),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              children: List.generate(4, (index) {
                                final selected =
                                    ukuranTeks == index;

                                return Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        ukuranTeks = index;
                                      });
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 200,
                                      ),
                                      height: 34,
                                      decoration: BoxDecoration(
                                        color: selected
                                            ? terracotta
                                            : Colors.transparent,
                                        borderRadius:
                                            BorderRadius.circular(25),
                                        boxShadow: selected
                                            ? [
                                                BoxShadow(
                                                  color: terracotta
                                                      .withValues(
                                                    alpha: 0.2,
                                                  ),
                                                  blurRadius: 5,
                                                  offset: const Offset(
                                                    0, 2,
                                                  ),
                                                ),
                                              ]
                                            : [],
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        'A',
                                        style: TextStyle(
                                          fontSize: ukuranFont[index],
                                          fontWeight: FontWeight.bold,
                                          color: selected
                                              ? Colors.white
                                              : darkBrown,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ),

                          const SizedBox(height: 9),

                          // KETERANGAN UKURAN
                          const Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Kecil',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: softBrown,
                                ),
                              ),
                              Text(
                                'Sangat besar',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: softBrown,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // TOMBOL SIMPAN DI BAGIAN BAWAH
            Padding(
              padding: const EdgeInsets.fromLTRB(
                20, 8, 20, 20,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 46,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFB66C5D),
                        Color(0xFF994D42),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: terracotta.withValues(
                          alpha: 0.25,
                        ),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: simpanPerubahan,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'Simpan perubahan',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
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
    );
  }

  // WIDGET INPUT
  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    ValueChanged<String>? onChanged,
  }) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: const TextStyle(
        fontSize: 13,
        color: darkBrown,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          fontSize: 12,
          color: Colors.grey,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(
            color: terracotta,
            width: 1,
          ),
        ),
      ),
    );
  }
}
