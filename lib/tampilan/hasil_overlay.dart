
import 'package:flutter/material.dart';

import 'komponen/baris_data.dart';
import 'komponen/kartu.dart';

class HasilOverlayTampilan extends StatelessWidget {
  const HasilOverlayTampilan({
    super.key,
    required this.namaJalan,
    required this.hoTeks,
    required this.hlTeks,
    required this.dwakilTeks,
    required this.drencanaTeks,
    required this.dwakilNilai,
    required this.drencanaNilai,
    required this.perluOverlay,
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
  final String hlTeks;
  final String dwakilTeks;
  final String drencanaTeks;

  final double dwakilNilai;
  final double drencanaNilai;

  final bool perluOverlay;

  final List<KartuData> kartu;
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

  // WARNA MENGIKUTI DESAIN BENKELMAN
  static const Color background = Color(0xFFF7EEE8);
  static const Color white = Color(0xFFFFFAF6);
  static const Color terracotta = Color(0xFFB9614C);
  static const Color terracottaLight = Color(0xFFC98A76);
  static const Color dark = Color(0xFF482E29);
  static const Color muted = Color(0xFF9B7C70);
  static const Color palePink = Color(0xFFF0D8CB);
  static const Color primaryDark = Color(0xFF914737);

  @override
  Widget build(BuildContext context) {
    final maxNilai = dwakilNilai > drencanaNilai
        ? dwakilNilai
        : drencanaNilai;

    final pembagi = maxNilai > 0 ? maxNilai : 1.0;

    final dwakilProgress =
        (dwakilNilai / pembagi).clamp(0.0, 1.0);

    final drencanaProgress =
        (drencanaNilai / pembagi).clamp(0.0, 1.0);

    return Container(
      color: background,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              children: [
                // HEADER
                Row(
                  children: [
                    _tombolKembali(),
                    const SizedBox(width: 13),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hasil Overlay',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: dark,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Gabungan Benkelman dan LHR',
                            style: TextStyle(
                              fontSize: 12,
                              color: muted,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Text(
                        '04 / 04',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: primaryDark,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // PROGRESS BAR
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: const LinearProgressIndicator(
                    value: 1,
                    minHeight: 6,
                    backgroundColor: Color(0xFFDDC6BA),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      primaryDark,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // HASIL HO
                Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: palePink,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFE2CFC4),
                      width: 1.2,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Tebal lapis tambah (Ho)',
                              style: TextStyle(
                                fontSize: 12,
                                color: muted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: perluOverlay ? terracotta : primaryDark,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: primaryDark.withValues(alpha: 0.18),
                                width: 0.8,
                              ),
                            ),
                            child: Text(
                              perluOverlay
                                  ? 'Perlu overlay'
                                  : 'Tidak perlu overlay',
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      if (perluOverlay)
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: hoTeks.replaceAll(' cm', ''),
                                style: const TextStyle(
                                  fontSize: 37,
                                  height: 1,
                                  fontWeight: FontWeight.w800,
                                  color: primaryDark,
                                ),
                              ),
                              const TextSpan(
                                text: ' cm',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: primaryDark,
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        const Text(
                          'Tidak perlu overlay',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: primaryDark,
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 13),

                // ILUSTRASI LAPISAN ASPAL
                Container(
                  padding: const EdgeInsets.fromLTRB(
                    14, 16, 14, 15,
                  ),
                  decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFE2CFC4),
                      width: 1.2,
                    ),
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 82,
                        child: Center(
                          child: _ilustrasiAspal(),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                _labelLapisan(
                                  'Overlay baru',
                                  active: true,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  hoTeks,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: dark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                _labelLapisan(
                                  'Lapis lama (HL)',
                                  active: false,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  hlTeks,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: dark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 13),

                // PERBANDINGAN DWAKIL DAN DRENCANA
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFE2CFC4),
                      width: 1.2,
                    ),
                  ),
                  child: Column(
                    children: [
                      _barisPerbandingan(
                        label: 'Dwakil',
                        nilai: dwakilTeks,
                        progress: dwakilProgress,
                        warna: terracotta,
                      ),

                      const SizedBox(height: 15),

                      _barisPerbandingan(
                        label: 'Drencana',
                        nilai: drencanaTeks,
                        progress: drencanaProgress,
                        warna: terracottaLight,
                      ),

                      const SizedBox(height: 15),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          _pesanKeputusan(),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: primaryDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 13),

                // RINCIAN PERHITUNGAN
                Container(
                  decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFE2CFC4),
                      width: 1.2,
                    ),
                  ),
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      dividerColor: Colors.transparent,
                    ),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(
                        14, 0, 14, 15,
                      ),
                      leading: const Icon(
                        Icons.description_outlined,
                        color: terracotta,
                        size: 21,
                      ),
                      title: const Text(
                        'Rincian perhitungan',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: dark,
                        ),
                      ),
                      children: [
                        for (final k in kartu)
                          Kartu(
                            judul: k.judul,
                            isi: [
                              for (final b in k.baris)
                                BarisData(
                                  label: b.$1,
                                  nilai: b.$2,
                                ),
                            ],
                          ),

                        ExpansionTile(
                          tilePadding: EdgeInsets.zero,
                          title: const Text(
                            'Rumus dan tahapan',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: dark,
                            ),
                          ),
                          children: [
                            for (final r in rumusTeks)
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 8,
                                ),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    r,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      height: 1.5,
                                      color: dark,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // DETAIL DATA RUAS
                        _tombolTambahan(
                          'Detail data ruas',
                          onDetailRuas,
                        ),

                        // LIHAT HASIL LHR
                        if (tampilkanLhr) ...[
                          const SizedBox(height: 10),
                          _tombolTambahan(
                            'Lihat hasil LHR per golongan',
                            onLihatLhr,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),

          // SATU TOMBOL UTAMA: SIMPAN HASIL / UNDUH PDF
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 15),
            color: background,
            child: SizedBox(
              width: double.infinity,
              height: 53,
              child: ElevatedButton(
                onPressed: bisaSimpan && !sedangSimpan
                    ? onSimpan
                    : siapCetak && !sedangPdf
                        ? onUnduhPdf
                        : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryDark,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: const Color(0xFFD8BDB2),
                  disabledForegroundColor: Colors.white,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  sedangSimpan
                      ? 'Menyimpan...'
                      : sedangPdf
                          ? 'Menyiapkan PDF...'
                          : bisaSimpan
                              ? 'Simpan Hasil'
                              : siapCetak
                                  ? 'Unduh PDF'
                                  : kembaliLabel,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // PESAN KEPUTUSAN
  String _pesanKeputusan() {
    if (!perluOverlay) {
      return 'Dwakil ≤ Drencana, overlay tidak diperlukan';
    }

    if (dwakilNilai > drencanaNilai) {
      return 'Dwakil > Drencana, overlay diperlukan';
    }

    return 'Overlay diperlukan berdasarkan hasil perhitungan';
  }

  // TOMBOL KEMBALI BULAT SEPERTI BENKELMAN
  Widget _tombolKembali() {
    return InkWell(
      onTap: onKembali,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 43,
        height: 43,
        decoration: const BoxDecoration(
          color: white,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.arrow_back_ios_new_rounded,
          color: dark,
          size: 17,
        ),
      ),
    );
  }

  // LABEL LAPISAN
  Widget _labelLapisan(
    String teks, {
    required bool active,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: active ? terracotta : white,
        borderRadius: BorderRadius.circular(25),
        border: active
            ? null
            : Border.all(
                color: const Color(0xFFE8CFC3),
              ),
      ),
      child: Text(
        teks,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: active ? Colors.white : primaryDark,
        ),
      ),
    );
  }

  // ILUSTRASI LAPISAN ASPAL 2D
  Widget _ilustrasiAspal() {
    return const SizedBox(
      width: 150,
      height: 68,
      child: CustomPaint(
        painter: _IlustrasiAspal2D(),
      ),
    );
  }

  // BARIS PERBANDINGAN
  Widget _barisPerbandingan({
    required String label,
    required String nilai,
    required double progress,
    required Color warna,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: muted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              nilai,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: const Color(0xFFDDC6BA),
            valueColor: AlwaysStoppedAnimation<Color>(warna),
          ),
        ),
      ],
    );
  }

  // TOMBOL DETAIL DATA RUAS DAN HASIL LHR
  Widget _tombolTambahan(
    String label,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryDark,
          backgroundColor: white,
          side: const BorderSide(
            color: Color(0xFFE8CFC3),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}


// Ilustrasi lapisan perkerasan 2D statis, tanpa animasi atau aset eksternal.
class _IlustrasiAspal2D extends CustomPainter {
  const _IlustrasiAspal2D();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 150, size.height / 68);

    // Bayangan lembut agar ilustrasi tetap terangkat tanpa efek 3D.
    final shadowPaint = Paint()
      ..color = const Color(0xFF542820).withValues(alpha: 0.09)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(19, 43, 112, 13),
        const Radius.circular(6),
      ),
      shadowPaint,
    );

    // Lapis lama: bidang dasar.
    final lapisLama = RRect.fromRectAndRadius(
      const Rect.fromLTWH(17, 38, 116, 15),
      const Radius.circular(6),
    );

    canvas.drawRRect(
      lapisLama,
      Paint()..color = const Color(0xFF8A685C),
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(20, 40, 110, 3),
        const Radius.circular(2),
      ),
      Paint()..color = const Color(0xFFB99B8E),
    );

    // Overlay baru: lapisan atas.
    final overlay = RRect.fromRectAndRadius(
      const Rect.fromLTWH(17, 14, 116, 17),
      const Radius.circular(6),
    );

    canvas.drawRRect(
      overlay,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFD88973),
            Color(0xFFB9614C),
          ],
        ).createShader(const Rect.fromLTWH(17, 14, 116, 17)),
    );

    // Highlight tipis pada permukaan overlay.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(23, 17, 104, 2),
        const Radius.circular(2),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.38),
    );

    // Garis pemisah antar lapisan.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(17, 32, 116, 3),
        const Radius.circular(1.5),
      ),
      Paint()..color = const Color(0xFFE8C7B9),
    );

    // Detail tekstur sederhana pada lapisan lama.
    final tekstur = Paint()
      ..color = const Color(0xFFD9C4B9).withValues(alpha: 0.55)
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(const Offset(29, 47), const Offset(43, 47), tekstur);
    canvas.drawLine(const Offset(51, 47), const Offset(59, 47), tekstur);
    canvas.drawLine(const Offset(105, 47), const Offset(119, 47), tekstur);

    // Outline halus agar bentuk tetap jelas di latar terang.
    final outline = Paint()
      ..color = const Color(0xFF914737).withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    canvas.drawRRect(overlay, outline);
    canvas.drawRRect(lapisLama, outline);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _IlustrasiAspal2D oldDelegate) => false;
}

class KartuData {
  const KartuData({
    required this.judul,
    required this.baris,
  });

  final String judul;
  final List<(String, String)> baris;
}
