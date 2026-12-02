
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';

import '../data/perhitungan_dao.dart';
import '../layanan/laporan_pdf.dart';
import '../layanan/perhitungan.dart';
import '../rumus/pembulatan.dart';
import '../tampilan/hasil_overlay.dart';
import 'detail_ruas.dart';
import 'hasil_lhr.dart';
import 'teks_rumus.dart';

class _DataHasil {
  _DataHasil(this.detail, this.pratinjau);

  final PerhitunganLengkap? detail;
  final HasilOverlay? pratinjau;
}

class HasilOverlayLayar extends StatefulWidget {
  const HasilOverlayLayar({
    super.key,
    required this.layanan,
    required this.dao,
    required this.idPerhitungan,
  });

  final PerhitunganLayanan layanan;
  final PerhitunganDao dao;
  final String idPerhitungan;

  @override
  State<HasilOverlayLayar> createState() =>
      _HasilOverlayLayarState();
}

class _HasilOverlayLayarState extends State<HasilOverlayLayar> {
  late Future<_DataHasil> _data;

  bool _sedangSimpan = false;
  bool _sedangPdf = false;

  @override
  void initState() {
    super.initState();
    _data = _muat();
  }

  Future<_DataHasil> _muat() async {
    final detail = await widget.dao.ambilDetail(
      widget.idPerhitungan,
    );

    if (detail == null) {
      return _DataHasil(null, null);
    }

    HasilOverlay? pratinjau;

    if (detail.perhitungan.statusTahap == 'lhr') {
      pratinjau = await widget.layanan.hitungOverlay(
        widget.idPerhitungan,
      );
    }

    return _DataHasil(detail, pratinjau);
  }

  Future<void> _simpan() async {
    if (_sedangSimpan) return;

    setState(() => _sedangSimpan = true);

    try {
      await widget.layanan.simpanOverlay(
        widget.idPerhitungan,
        waktu: DateTime.now(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Hasil berhasil disimpan.'),
        ),
      );

      setState(() {
        _data = _muat();
      });
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal menyimpan. Coba lagi.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _sedangSimpan = false);
      }
    }
  }

  Future<void> _unduhPdf() async {
    if (_sedangPdf) return;

    setState(() => _sedangPdf = true);

    try {
      final detail = await widget.dao.ambilDetail(
        widget.idPerhitungan,
      );

      if (detail == null) {
        throw StateError('Perhitungan tidak ditemukan.');
      }

      final bytes = await buatLaporanPdf(detail);

      final nama = namaFileLaporan(
        detail.perhitungan.namaJalan,
      );

      await Printing.layoutPdf(
        onLayout: (_) async => bytes,
        name: nama,
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gagal membuat PDF. Coba lagi.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _sedangPdf = false);
      }
    }
  }

  void _bukaHasilLhr() {
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => HasilLhrLayar(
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
      backgroundColor: const Color(0xFFF4F5F9),
      body: SafeArea(
        child: FutureBuilder<_DataHasil>(
          future: _data,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFA44938),
                ),
              );
            }

            final data = snap.data;
            final detail = data?.detail;

            if (snap.hasError || detail == null) {
              return const Center(
                child: Text('Data tidak dapat dibaca.'),
              );
            }

            final p = detail.perhitungan;
            final pratinjau = data!.pratinjau;

            final jumlahValid = detail.titik
                .where((t) => t.statusTitik == 'valid')
                .length;

            final totalLhr = detail.kendaraan.fold<double>(
              0,
              (jum, k) => jum + k.lhrAwal,
            );

            // HASIL PERHITUNGAN OVERLAY
            final keputusan = pratinjau?.keputusan ?? p.keputusan;
            final ho = pratinjau?.ho ?? p.hoCm;

            final perluOverlay = keputusan == 'O02';

            final hoTeks = perluOverlay
                ? '${_teks(ho, formatHo)} cm'
                : 'Tidak perlu overlay';

            return HasilOverlayTampilan(
              namaJalan: p.namaJalan,

              // DATA KARTU UTAMA
              hoTeks: hoTeks,
              hlTeks: '${_teks(p.hlCm, formatHo)} cm',

              dwakilTeks:
                  '${_teks(p.dwakilMm, formatDb)} mm',

              drencanaTeks:
                  '${_teks(p.drencanaMm, formatDb)} mm',

              dwakilNilai: p.dwakilMm ?? 0,
              drencanaNilai: p.drencanaMm ?? 0,

              perluOverlay: perluOverlay,

              // RINCIAN PERHITUNGAN
              kartu: [
                KartuData(
                  judul: 'Data ruas',
                  baris: [
                    ('HL (cm)', _teks(p.hlCm, formatHo)),
                    ('Kelas jalan', p.kelasJalan),
                    (
                      'Beban acuan (ton)',
                      formatHo(p.bebanAcuanTon),
                    ),
                  ],
                ),

                KartuData(
                  judul: 'Benkelman (k = 2)',
                  baris: [
                    ('Titik valid (n)', '$jumlahValid'),
                    ('dR (mm)', _teks(p.drMm, formatDb)),
                    ('S (mm)', _teks(p.sMm, formatDb)),
                    ('FK (%)', _teks(p.fkPercent, formatFk)),
                    ('Status FK', _labelFk(p.statusFk)),
                    (
                      'Dwakil (mm)',
                      _teks(p.dwakilMm, formatDb),
                    ),
                  ],
                ),

                KartuData(
                  judul: 'LHR',
                  baris: [
                    ('Tahun survei', '${p.tahunSurvei ?? '-'}'),
                    (
                      'Total LHR awal (kendaraan/hari)',
                      formatCesa(totalLhr),
                    ),
                    (
                      'Umur rencana (tahun)',
                      '${p.umurRencana ?? '-'}',
                    ),
                    (
                      'i (%)',
                      _teks(
                        p.i,
                        (i) => formatFk(i * 100),
                      ),
                    ),
                    (
                      'Jumlah lajur per arah',
                      '${p.jumlahLajurPerArah ?? '-'}',
                    ),
                    ('DD', _teks(p.dd, formatFk)),
                    ('DL', _teks(p.dl, formatFk)),
                    ('R1', _teks(p.r1, formatHo)),
                    ('R2', _teks(p.r2, formatHo)),
                    ('CESA (ESA)', _teks(p.cesa, formatCesa)),
                    (
                      'Drencana (mm)',
                      _teks(p.drencanaMm, formatDb),
                    ),
                  ],
                ),
              ],

              rumusTeks: const [
                rumusKeputusan,
                rumusHo,
                rumusDrencana,
              ],

              siapCetak: p.statusTahap == 'selesai',
              sedangPdf: _sedangPdf,
              sedangSimpan: _sedangSimpan,
              bisaSimpan: pratinjau != null,
              tampilkanLhr: p.cesa != null,

              kembaliLabel: pratinjau == null
                  ? 'Kembali ke Beranda'
                  : 'Kembali tanpa menyimpan',

              onUnduhPdf: _unduhPdf,
              onSimpan: _simpan,
              onLihatLhr: _bukaHasilLhr,
              onDetailRuas: _bukaDetailRuas,

              onKembali: () {
                if (pratinjau == null) {
                  Navigator.of(context).popUntil(
                    (route) => route.isFirst,
                  );
                } else {
                  Navigator.pop(context);
                }
              },
            );
          },
        ),
      ),
    );
  }
}
