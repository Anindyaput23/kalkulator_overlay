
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

  static const Color background = Color(0xFFF4F5F9);
  static const Color terracotta = Color(0xFFA44938);
  static const Color dark = Color(0xFF252832);
  static const Color muted = Color(0xFF858894);
  static const Color white = Colors.white;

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
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                children: [
                  // HEADER
                  Row(
                    children: [
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: const Color(0xFFE3E4E8),
                            ),
                          ),
                          child: const Icon(
                            Icons.chevron_left,
                            color: Color(0xFF687080),
                            size: 22,
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pengaturan',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: dark,
                            ),
                          ),
                          Text(
                            'Tampilan',
                            style: TextStyle(
                              fontSize: 10,
                              color: muted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // GARIS PEMBATAS
                  Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: terracotta,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  const SizedBox(height: 17),

                  // PENGATURAN UKURAN TEKS
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFE4E5E9),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Ukuran teks',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: dark,
                                ),
                              ),
                            ),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: white,
                                borderRadius: BorderRadius.circular(7),
                                border: Border.all(
                                  color: const Color(0xFFE5E6E9),
                                ),
                              ),
                              child: Text(
                                _labelUkuran(_ukuranTerpilih),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: dark,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // PILIHAN UKURAN TEKS
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F8FA),
                            borderRadius: BorderRadius.circular(10),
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
                                    height: 34,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: aktif
                                          ? terracotta
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      'A',
                                      style: TextStyle(
                                        fontSize: [
                                          10.0,
                                          12.0,
                                          15.0,
                                          18.0,
                                        ][index],
                                        fontWeight: FontWeight.bold,
                                        color: aktif
                                            ? white
                                            : const Color(0xFF74372E),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // LABEL UKURAN
                        const Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Kecil',
                              style: TextStyle(
                                fontSize: 10,
                                color: muted,
                              ),
                            ),
                            Text(
                              'Sangat besar',
                              style: TextStyle(
                                fontSize: 10,
                                color: muted,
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

            // TOMBOL SIMPAN
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              child: SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                  onPressed: _simpan,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: terracotta,
                    foregroundColor: white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Simpan perubahan',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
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
