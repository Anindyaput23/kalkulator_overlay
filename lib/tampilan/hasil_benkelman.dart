
import 'package:flutter/material.dart';

class BarisHasil {
  const BarisHasil(this.label, this.nilai);

  final String label;
  final String nilai;
}

class KriteriaHasil {
  const KriteriaHasil(this.label, this.ok);

  final String label;
  final bool ok;
}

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

  static const Color _utama = Color(0xFF9B5D43);
  static const Color _teks = Color(0xFF342A25);
  static const Color _sekunder = Color(0xFF66534B);
  static const Color _latar = Color(0xFFFAF6F1);
  static const Color _putih = Color(0xFFFFFCFA);
  static const Color _garis = Color(0xFFDCC8BD);
  static const Color _hijau = Color(0xFF236B3A);
  static const Color _merah = Color(0xFFA63F35);

  // DEKORASI KARTU

  BoxDecoration _dekorasiKartu({
    Color warna = _putih,
    double radius = 13,
  }) {
    return BoxDecoration(
      color: warna,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: _garis, width: 1.2),
    );
  }

  // JUDUL BAGIAN

  Widget _judulBagian(
    String judul, {
    String? keterangan,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            judul,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: _teks,
            ),
          ),
          if (keterangan != null) ...[
            const SizedBox(height: 3),
            Text(
              keterangan,
              style: const TextStyle(
                fontSize: 11,
                color: _sekunder,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // RINGKASAN HASIL

  Widget _kartuRingkasan() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 11,
      ),
      decoration: _dekorasiKartu(
        warna: const Color(0xFF9B5D43),
      ),
      child: Column(
        children: [
          for (int i = 0; i < ringkasan.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      ringkasan[i].label,
                      style: const TextStyle(
                        fontSize: 13,
                        color: const Color(0xFFF7E8E1),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    ringkasan[i].nilai,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            if (i != ringkasan.length - 1)
              const Divider(
                height: 1,
                thickness: 0.6,
                color: Color(0x66FFFFFF),
              ),
          ],
        ],
      ),
    );
  }

  // KRITERIA

  Widget _kartuKriteria() {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 11, 14, 11),
      decoration: _dekorasiKartu(),
      child: Column(
        children: [
          for (int i = 0; i < kriteria.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Icon(
                    kriteria[i].ok
                        ? Icons.check_circle_rounded
                        : Icons.cancel_rounded,
                    color: kriteria[i].ok ? _hijau : _merah,
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      kriteria[i].label,
                      style: const TextStyle(
                        fontSize: 13,
                        color: _teks,
                      ),
                    ),
                  ),
                  Text(
                    kriteria[i].ok ? 'Lolos' : 'Tidak lolos',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: kriteria[i].ok ? _hijau : _merah,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // STATUS HASIL

  Widget _kartuStatus() {
    final warna = lolos ? _hijau : _merah;
    final latar = lolos
        ? const Color(0xFFE8F3E9)
        : const Color(0xFFF9E9E5);

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: latar,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: warna.withValues(alpha: 0.38),
          width: 1.2,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.75),
              shape: BoxShape.circle,
            ),
            child: Icon(
              lolos
                  ? Icons.check_rounded
                  : Icons.priority_high_rounded,
              color: warna,
              size: 19,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lolos
                      ? 'Perhitungan memenuhi kriteria'
                      : 'Perhitungan belum memenuhi kriteria',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: warna,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  lolos
                      ? 'Data dapat dilanjutkan ke perhitungan LHR.'
                      : 'Periksa kembali data titik Benkelman.',
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.4,
                    color: _teks,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // KARTU RUMUS

  Widget _kartuRumus({
    required String nomor,
    required String judul,
    required String rumus,
    required IconData ikon,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(13),
      decoration: _dekorasiKartu(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: _latar,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(
                  ikon,
                  size: 17,
                  color: _utama,
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  judul,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _teks,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: _latar,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  nomor,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: _utama,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: _latar,
              borderRadius: BorderRadius.circular(9),
            ),
            child: SelectableText(
              rumus,
              style: const TextStyle(
                fontSize: 12,
                height: 1.55,
                color: _teks,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // BARIS LANGKAH PERHITUNGAN

  Widget _barisLangkah(
    LangkahHasil langkah,
    int index,
  ) {
    return Theme(
      data: ThemeData(
        useMaterial3: true,
        dividerColor: Colors.transparent,
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 10),
        childrenPadding: const EdgeInsets.fromLTRB(38, 0, 10, 10),
        minTileHeight: 43,
        visualDensity: VisualDensity.compact,
        trailing: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: _sekunder,
          size: 19,
        ),
        title: Row(
          children: [
            Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _latar,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: _utama,
                ),
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Text(
                langkah.judul,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _teks,
                ),
              ),
            ),
            Flexible(
              child: Text(
                langkah.nilai,
                textAlign: TextAlign.end,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: _utama,
                ),
              ),
            ),
          ],
        ),
        children: [
          if (langkah.rumus.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _latar,
                borderRadius: BorderRadius.circular(8),
              ),
              child: SelectableText(
                langkah.rumus,
                style: const TextStyle(
                  fontSize: 11,
                  height: 1.5,
                  color: _sekunder,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // KARTU PER STA

  Widget _kartuSta(
    TahapanTitikHasil titik,
    int index,
  ) {
    final warnaStatus = titik.diteruskan ? _hijau : _merah;

    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      decoration: _dekorasiKartu(),
      child: Theme(
        data: ThemeData(
          useMaterial3: true,
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          initiallyExpanded: index == 0,
          tilePadding: const EdgeInsets.symmetric(horizontal: 12),
          childrenPadding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
          minTileHeight: 62,
          trailing: const Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 20,
            color: _sekunder,
          ),
          title: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: _latar,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.location_on_outlined,
                  size: 18,
                  color: _utama,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Titik ${index + 1}',
                      style: const TextStyle(
                        fontSize: 10,
                        color: _sekunder,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'STA ${titik.sta}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _teks,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: titik.diteruskan
                      ? const Color(0xFFE8F3E9)
                      : const Color(0xFFF9E9E5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      titik.diteruskan
                          ? Icons.check_circle
                          : Icons.cancel,
                      size: 12,
                      color: warnaStatus,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      titik.diteruskan ? 'Valid' : 'Tidak valid',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: warnaStatus,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          children: [
            const Divider(
              height: 1,
              color: _garis,
            ),
            const SizedBox(height: 5),
            for (int i = 0; i < titik.langkah.length; i++)
              _barisLangkah(titik.langkah[i], i),
            if (!titik.diteruskan)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 5),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9E9E5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'TL di luar 20–70 °C. Ft tidak dihitung. '
                  'Titik tidak diteruskan.',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.45,
                    color: _merah,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // RINCIAN PERHITUNGAN
  // BuildContext diterima melalui parameter fungsi.

  Widget _rincianPerhitungan(BuildContext context) {
    return Container(
      decoration: _dekorasiKartu(),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 13),
          childrenPadding: const EdgeInsets.fromLTRB(13, 0, 13, 13),
          minTileHeight: 72,
          initiallyExpanded: false,
          leading: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFF5E6DE),
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.calculate_outlined,
              color: _utama,
              size: 20,
            ),
          ),
          title: const Text(
            'Rumus dan tahapan perhitungan',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: _teks,
            ),
          ),
          subtitle: const Padding(
            padding: EdgeInsets.only(top: 3),
            child: Text(
              'Rincian proses perhitungan Benkelman',
              style: TextStyle(
                fontSize: 10,
                color: _sekunder,
              ),
            ),
          ),
          children: [
            const SizedBox(height: 5),
            _judulBagian(
              'Rumus utama',
              keterangan: 'Dasar perhitungan statistik dan Dwakil',
            ),
            _kartuRumus(
              nomor: '01',
              judul: 'Perhitungan Statistik',
              rumus: rumusStatistik,
              ikon: Icons.functions_rounded,
            ),
            _kartuRumus(
              nomor: '02',
              judul: 'Perhitungan Dwakil',
              rumus: rumusDwakil,
              ikon: Icons.calculate_outlined,
            ),
            const SizedBox(height: 9),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Tahapan per STA',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: _teks,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: _latar,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${tahapan.length} titik',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: _utama,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (tahapan.isEmpty)
              const Text(
                'Belum ada tahapan perhitungan.',
                style: TextStyle(
                  fontSize: 12,
                  color: _sekunder,
                ),
              )
            else
              for (int i = 0; i < tahapan.length; i++)
                _kartuSta(tahapan[i], i),
          ],
        ),
      ),
    );
  }

  // TOMBOL OUTLINE

  Widget _tombolOutline({
    required String judul,
    required VoidCallback aksi,
    IconData? ikon,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 43,
      child: OutlinedButton(
        onPressed: aksi,
        style: OutlinedButton.styleFrom(
          foregroundColor: _utama,
          side: const BorderSide(
            color: Color(0xFFD8B9AA),
          ),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (ikon != null) ...[
              Icon(ikon, size: 17),
              const SizedBox(width: 7),
            ],
            Text(
              judul,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TOMBOL UTAMA

  Widget _tombolUtama() {
    return SizedBox(
      width: double.infinity,
      height: 44,
      child: FilledButton(
        onPressed: onLanjutLhr,
        style: FilledButton.styleFrom(
          backgroundColor: _utama,
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFFD8C6BE),
          disabledForegroundColor: Colors.white,
          shape: const StadiumBorder(),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Lanjut ke LHR',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(width: 7),
            Icon(
              Icons.arrow_forward_rounded,
              size: 17,
            ),
          ],
        ),
      ),
    );
  }

  // BUILD

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(15, 15, 15, 22),
      children: [
        Text(
          namaJalan,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.4,
            color: _teks,
          ),
        ),

        const SizedBox(height: 14),

        _judulBagian('Ringkasan hasil'),
        _kartuRingkasan(),

        const SizedBox(height: 15),

        _judulBagian(
          'Pemeriksaan kriteria',
          keterangan: 'Persyaratan kelayakan hasil Benkelman',
        ),
        _kartuKriteria(),

        const SizedBox(height: 13),

        _kartuStatus(),

        const SizedBox(height: 15),

        // Context dikirim ke fungsi rincian.
        _rincianPerhitungan(context),

        const SizedBox(height: 17),

        _tombolOutline(
          judul: 'Detail data ruas',
          ikon: Icons.description_outlined,
          aksi: onDetailRuas,
        ),

        const SizedBox(height: 9),

        _tombolUtama(),

        const SizedBox(height: 9),

        _tombolOutline(
          judul: 'Kembali',
          ikon: Icons.arrow_back_rounded,
          aksi: onKembali,
        ),

        const SizedBox(height: 10),
      ],
    );
  }
}
