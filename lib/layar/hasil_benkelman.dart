
import 'package:flutter/material.dart';

import '../data/perhitungan_dao.dart';
import '../layanan/perhitungan.dart';
import '../rumus/pembulatan.dart';
import '../tampilan/hasil_benkelman.dart';
import 'detail_ruas.dart';
import 'lhr.dart';
import 'teks_rumus.dart';

class HasilBenkelmanLayar extends StatefulWidget {
  const HasilBenkelmanLayar({
    super.key,
    required this.layanan,
    required this.dao,
    required this.idPerhitungan,
  });

  final PerhitunganLayanan layanan;
  final PerhitunganDao dao;
  final String idPerhitungan;

  @override
  State<HasilBenkelmanLayar> createState() =>
      _HasilBenkelmanLayarState();
}

class _HasilBenkelmanLayarState
    extends State<HasilBenkelmanLayar> {
  late Future<PerhitunganLengkap?> _detail;

  static const Color _warnaUtama = Color(0xFF9B5D43);
  static const Color _warnaLatar = Color(0xFFF9F4EF);
  static const Color _warnaTeks = Color(0xFF342A25);

  @override
  void initState() {
    super.initState();
    _detail = widget.dao.ambilDetail(widget.idPerhitungan);
  }

  void _lanjutLhr() {
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => LhrLayar(
          layanan: widget.layanan,
          dao: widget.dao,
          idPerhitungan: widget.idPerhitungan,
        ),
      ),
    );
  }

  void _bukaDetailRuas() {
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => DetailRuasLayar(
          dao: widget.dao,
          idPerhitungan: widget.idPerhitungan,
        ),
      ),
    );
  }

  String _teks(
    double? nilai,
    String Function(double) format,
  ) {
    return nilai == null ? '-' : format(nilai);
  }

  String _labelFk(String? status) {
    switch (status) {
      case 'sangat_baik':
        return 'Sangat baik';
      case 'baik':
        return 'Baik';
      case 'cukup_baik':
        return 'Cukup baik';
      case 'tidak_diizinkan':
        return 'Tidak diizinkan';
      default:
        return '-';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _warnaLatar,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF2DDD7),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 60,
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.only(left: 9),
          child: Center(
            child: Material(
              color: const Color(0xFFFFF9F6),
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => Navigator.pop(context),
                child: const SizedBox(
                  width: 42,
                  height: 42,
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 17,
                    color: _warnaUtama,
                  ),
                ),
              ),
            ),
          ),
        ),
        title: const Text(
          'Hasil Benkelman',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            color: _warnaTeks,
          ),
        ),
      ),
      body: FutureBuilder<PerhitunganLengkap?>(
        future: _detail,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(
                color: _warnaUtama,
              ),
            );
          }

          final data = snap.data;

          if (snap.hasError || data == null) {
            return const Center(
              child: Text(
                'Data tidak dapat dibaca.',
                style: TextStyle(color: _warnaTeks),
              ),
            );
          }

          final p = data.perhitungan;

          final jumlahValid = data.titik
              .where((t) => t.statusTitik == 'valid')
              .length;

          final lolos = p.dwakilMm != null;

          return HasilBenkelmanTampilan(
            namaJalan: p.namaJalan,
            ringkasan: [
              BarisHasil('Titik valid (n)', '$jumlahValid'),
              BarisHasil('dR (mm)', _teks(p.drMm, formatDb)),
              BarisHasil('S (mm)', _teks(p.sMm, formatDb)),
              BarisHasil('FK (%)', _teks(p.fkPercent, formatFk)),
              BarisHasil('Status FK', _labelFk(p.statusFk)),
              BarisHasil(
                'Dwakil (mm), k = 2',
                _teks(p.dwakilMm, formatDb),
              ),
            ],
            kriteria: [
              KriteriaHasil(
                'Jumlah titik valid ≥ 2',
                jumlahValid >= 2,
              ),
              KriteriaHasil(
                'dR > 0',
                p.drMm != null && p.drMm! > 0,
              ),
              KriteriaHasil(
                'FK ≤ 30%',
                p.fkPercent != null && p.fkPercent! <= 30,
              ),
            ],
            lolos: lolos,
            tahapan: [
              for (final t in data.titik)
                TahapanTitikHasil(
                  sta: t.sta,
                  diteruskan: t.statusTitik == 'valid',
                  langkah: [
                    LangkahHasil(
                      judul: 'Tu + Tp',
                      nilai: '${formatHo(t.tuC + t.tpC)} °C',
                      rumus: rumusTuTp,
                    ),
                    LangkahHasil(
                      judul: 'Tt',
                      nilai: '${_teks(t.ttC, formatTt)} °C',
                      rumus: rumusTt,
                    ),
                    LangkahHasil(
                      judul: 'Tb',
                      nilai: '${_teks(t.tbC, formatTb)} °C',
                      rumus: rumusTb,
                    ),
                    LangkahHasil(
                      judul: 'TL',
                      nilai: '${_teks(t.tlC, formatTl)} °C',
                      rumus: rumusTl,
                    ),
                    LangkahHasil(
                      judul: 'Ft',
                      nilai: _teks(t.ft, formatFt),
                      rumus: rumusFt,
                    ),
                    LangkahHasil(
                      judul: 'Ca',
                      nilai: _teks(t.ca, formatFk),
                      rumus: rumusCa,
                    ),
                    LangkahHasil(
                      judul: 'FKB-BB',
                      nilai: _teks(t.fkbBb, formatLendutan),
                      rumus: rumusFkbBb,
                    ),
                    LangkahHasil(
                      judul: 'dB (mm)',
                      nilai: _teks(t.dbMm, formatDb),
                      rumus: rumusDb,
                    ),
                  ],
                ),
            ],
            rumusStatistik: rumusStatistik,
            rumusDwakil: rumusDwakil,
            onDetailRuas: _bukaDetailRuas,
            onLanjutLhr: lolos ? _lanjutLhr : null,
            onKembali: () => Navigator.pop(context),
          );
        },
      ),
    );
  }
}
