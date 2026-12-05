
import 'package:flutter/material.dart';

class PengaturanTampilan extends StatefulWidget {
  const PengaturanTampilan({
    super.key,
    required this.ukuranTeks,
    required this.onUbahUkuran,
  });

  final int ukuranTeks;
  final ValueChanged<int> onUbahUkuran;

  @override
  State<PengaturanTampilan> createState() =>
      _PengaturanTampilanState();
}

class _PengaturanTampilanState extends State<PengaturanTampilan> {
  late int _ukuranTerpilih;

  static const Color _latar = Color(0xFFF7EEE8);
  static const Color _kartu = Color(0xFFFFFAF6);
  static const Color _utama = Color(0xFF9B5D43);
  static const Color _utamaGelap = Color(0xFF914737);
  static const Color _teks = Color(0xFF482E29);
  static const Color _sekunder = Color(0xFF9B7C70);
  static const Color _garis = Color(0xFFEADBD2);

  @override
  void initState() {
    super.initState();
    _ukuranTerpilih = widget.ukuranTeks;
  }

  @override
  void didUpdateWidget(covariant PengaturanTampilan oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.ukuranTeks != widget.ukuranTeks) {
      _ukuranTerpilih = widget.ukuranTeks;
    }
  }

  void _simpan() {
    widget.onUbahUkuran(_ukuranTerpilih);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _latar,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                children: [
                  Row(
                    children: [
                      Material(
                        color: _kartu,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => Navigator.pop(context),
                          child: const SizedBox(
                            width: 43,
                            height: 43,
                            child: Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 17,
                              color: _utama,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pengaturan',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.w800,
                                color: _teks,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Tampilan aplikasi',
                              style: TextStyle(
                                fontSize: 12,
                                color: _sekunder,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  Container(
                    height: 5,
                    decoration: BoxDecoration(
                      color: _utama,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: _kartu,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _garis,
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: _teks.withValues(alpha: 0.035),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 39,
                              height: 39,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3E2D9),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.text_fields_rounded,
                                color: _utama,
                                size: 21,
                              ),
                            ),
                            const SizedBox(width: 11),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Ukuran teks',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: _teks,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Atur ukuran tulisan aplikasi',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: _sekunder,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3E2D9),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                _labelUkuran(_ukuranTerpilih),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  color: _utamaGelap,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 22),

                        Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: _latar,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: _garis,
                            ),
                          ),
                          child: Row(
                            children: List.generate(4, (index) {
                              final aktif = _ukuranTerpilih == index;

                              return Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _ukuranTerpilih = index;
                                    });
                                  },
                                  child: AnimatedContainer(
                                    duration: const Duration(
                                      milliseconds: 180,
                                    ),
                                    height: 43,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: aktif
                                          ? _utama
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: aktif
                                          ? [
                                              BoxShadow(
                                                color: _utama.withValues(
                                                  alpha: 0.20,
                                                ),
                                                blurRadius: 7,
                                                offset: const Offset(0, 3),
                                              ),
                                            ]
                                          : null,
                                    ),
                                    child: Text(
                                      'A',
                                      style: TextStyle(
                                        fontSize: [
                                          11.0,
                                          13.0,
                                          16.0,
                                          19.0,
                                        ][index],
                                        fontWeight: FontWeight.w800,
                                        color: aktif
                                            ? _kartu
                                            : _utamaGelap,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),

                        const SizedBox(height: 11),

                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Kecil',
                              style: TextStyle(
                                fontSize: 11,
                                color: _sekunder,
                              ),
                            ),
                            Text(
                              'Sangat besar',
                              style: TextStyle(
                                fontSize: 11,
                                color: _sekunder,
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

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _simpan,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _utama,
                    foregroundColor: _kartu,
                    elevation: 2,
                    shadowColor: _utama.withValues(alpha: 0.22),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Simpan perubahan',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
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

  String _labelUkuran(int indeks) {
    switch (indeks) {
      case 0:
        return 'Kecil';
      case 1:
        return 'Normal';
      case 2:
        return 'Besar';
      case 3:
        return 'Sangat besar';
      default:
        return 'Normal';
    }
  }
}
