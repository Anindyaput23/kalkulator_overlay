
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

  static const Color background = Color(0xFFF4F5F9);
  static const Color white = Color(0xFFFFFFFF);
  static const Color terracotta = Color(0xFFA44938);
  static const Color terracottaLight = Color(0xFFE8B7AA);
  static const Color dark = Color(0xFF252832);
  static const Color muted = Color(0xFF858894);
  static const Color palePink = Color(0xFFF9ECE8);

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
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              children: [
                // HEADER
                Row(
                  children: [
                    _tombolKembali(),

                    const SizedBox(width: 10),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hasil Overlay',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: dark,
                            ),
                          ),
                          Text(
                            'Gabungan Benkelman dan LHR',
                            style: TextStyle(
                              fontSize: 10,
                              color: muted,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color(0xFFE6E7EB),
                        ),
                      ),
                      child: const Text(
                        '04 / 04',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: dark,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: terracotta,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                const SizedBox(height: 17),

                // HASIL HO
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: palePink,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: const Color(0xFFF0DCD6),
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
                                fontSize: 11,
                                color: muted,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: perluOverlay
                                  ? terracotta
                                  : const Color(0xFF648B72),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Text(
                              perluOverlay
                                  ? 'Perlu overlay'
                                  : 'Tidak perlu overlay',
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                color: white,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // LANGSUNG MENANGANI KEDUA KONDISI
                      if (perluOverlay)
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: hoTeks.replaceAll(' cm', ''),
                                style: const TextStyle(
                                  fontSize: 37,
                                  height: 1,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF74372E),
                                ),
                              ),
                              const TextSpan(
                                text: ' cm',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF74372E),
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
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF648B72),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // ILUSTRASI LAPISAN ASPAL
                Container(
                  padding: const EdgeInsets.fromLTRB(
                    14, 16, 14, 13,
                  ),
                  decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: const Color(0xFFE4E5E9),
                    ),
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 95,
                        child: Center(
                          child: _ilustrasiAspal(),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                _labelLapisan(
                                  'Overlay baru',
                                  active: true,
                                ),
                                const SizedBox(height: 7),
                                Text(
                                  hoTeks,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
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
                                const SizedBox(height: 7),
                                Text(
                                  hlTeks,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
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

                const SizedBox(height: 12),

                // PERBANDINGAN DWAKIL DAN DRENCANA
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: const Color(0xFFE4E5E9),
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

                      const SizedBox(height: 13),

                      _barisPerbandingan(
                        label: 'Drencana',
                        nilai: drencanaTeks,
                        progress: drencanaProgress,
                        warna: terracottaLight,
                      ),

                      const SizedBox(height: 14),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          _pesanKeputusan(),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: terracotta,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // RINCIAN TAMBAHAN
                Container(
                  decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(
                      color: const Color(0xFFE4E5E9),
                    ),
                  ),
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      dividerColor: Colors.transparent,
                    ),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(
                        horizontal: 13,
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(
                        12, 0, 12, 12,
                      ),
                      leading: const Icon(
                        Icons.description_outlined,
                        color: terracotta,
                        size: 20,
                      ),
                      title: const Text(
                        'Rincian perhitungan',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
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
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          children: [
                            for (final r in rumusTeks)
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 7,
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

                        const SizedBox(height: 8),

                        _tombolTambahan(
                          'Detail data ruas',
                          Icons.route_outlined,
                          onDetailRuas,
                        ),

                        if (tampilkanLhr) ...[
                          const SizedBox(height: 8),
                          _tombolTambahan(
                            'Lihat hasil LHR per golongan',
                            Icons.analytics_outlined,
                            onLihatLhr,
                          ),
                        ],

                        if (siapCetak) ...[
                          const SizedBox(height: 8),
                          _tombolTambahan(
                            sedangPdf
                                ? 'Menyiapkan PDF...'
                                : 'Unduh PDF',
                            Icons.picture_as_pdf_outlined,
                            () {
                              if (!sedangPdf) {
                                onUnduhPdf?.call();
                              }
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // TOMBOL SIMPAN
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 15),
            color: background,
            child: SizedBox(
              height: 45,
              child: OutlinedButton(
                onPressed: bisaSimpan && !sedangSimpan
                    ? onSimpan
                    : siapCetak && !sedangPdf
                        ? onUnduhPdf
                        : null,
                style: OutlinedButton.styleFrom(
                  backgroundColor: white,
                  foregroundColor: dark,
                  disabledForegroundColor: muted,
                  side: const BorderSide(
                    color: Color(0xFFE0E2E6),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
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
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _pesanKeputusan() {
    if (!perluOverlay) {
      return 'Dwakil ≤ Drencana, overlay tidak diperlukan';
    }

    if (dwakilNilai > drencanaNilai) {
      return 'Dwakil > Drencana, overlay diperlukan';
    }

    return 'Overlay diperlukan berdasarkan hasil perhitungan';
  }

  Widget _tombolKembali() {
    return InkWell(
      onTap: onKembali,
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
          color: dark,
          size: 22,
        ),
      ),
    );
  }

  Widget _labelLapisan(
    String teks, {
    required bool active,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: active ? terracotta : white,
        borderRadius: BorderRadius.circular(7),
        border: active
            ? null
            : Border.all(
                color: const Color(0xFFE0E1E5),
              ),
      ),
      child: Text(
        teks,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w600,
          color: active ? white : dark,
        ),
      ),
    );
  }

  Widget _ilustrasiAspal() {
    return SizedBox(
      width: 145,
      height: 85,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 39,
            child: Transform.rotate(
              angle: -0.12,
              child: Container(
                width: 100,
                height: 39,
                decoration: BoxDecoration(
                  color: const Color(0xFF71372E),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          Positioned(
            top: 32,
            child: Transform.rotate(
              angle: -0.12,
              child: Container(
                width: 100,
                height: 37,
                decoration: BoxDecoration(
                  color: const Color(0xFFB8A49B),
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
            ),
          ),
          Positioned(
            top: 24,
            child: Transform.rotate(
              angle: -0.12,
              child: Container(
                width: 100,
                height: 37,
                decoration: BoxDecoration(
                  color: const Color(0xFFF4E8E2),
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(
                    color: const Color(0xFFE6D8D0),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.07),
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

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
                  fontSize: 11,
                  color: muted,
                ),
              ),
            ),
            Text(
              nilai,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: dark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: const Color(0xFFECEDEF),
            valueColor: AlwaysStoppedAnimation<Color>(warna),
          ),
        ),
      ],
    );
  }

  Widget _tombolTambahan(
    String label,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 16),
        label: Text(
          label,
          style: const TextStyle(fontSize: 11),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: terracotta,
          side: const BorderSide(
            color: Color(0xFFE6D2CC),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7),
          ),
        ),
      ),
    );
  }
}

class KartuData {
  const KartuData({
    required this.judul,
    required this.baris,
  });

  final String judul;
  final List<(String, String)> baris;
}
