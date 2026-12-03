
import 'package:flutter/material.dart';

import '../data/perhitungan_dao.dart';
import '../rumus/pembulatan.dart';
import '../tampilan/hasil_lhr.dart';
import 'teks_rumus.dart';

const Map<String, String> _namaPekerjaan = {
  'pb': 'Pembangunan (PB)',
  'pn': 'Peningkatan (PN)',
  'pm': 'Pemeliharaan (PM)',
};

class HasilLhrLayar extends StatefulWidget {
  const HasilLhrLayar({
    super.key,
    required this.dao,
    required this.idPerhitungan,
  });

  final PerhitunganDao dao;
  final String idPerhitungan;

  @override
  State<HasilLhrLayar> createState() => _HasilLhrLayarState();
}

class _HasilLhrLayarState extends State<HasilLhrLayar> {
  late Future<PerhitunganLengkap?> _detail;

  @override
  void initState() {
    super.initState();
    _detail = widget.dao.ambilDetail(widget.idPerhitungan);
  }

  String _teks(
    double? nilai,
    String Function(double) format,
  ) {
    return nilai == null ? '-' : format(nilai);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PerhitunganLengkap?>(
      future: _detail,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Scaffold(
            backgroundColor: Color(0xFFF7EEE8),
            body: Center(
              child: CircularProgressIndicator(
                color: Color(0xFF914737),
              ),
            ),
          );
        }

        final data = snap.data;

        if (snap.hasError || data == null) {
          return Scaffold(
            backgroundColor: const Color(0xFFF7EEE8),
            appBar: AppBar(
              backgroundColor: const Color(0xFFF7EEE8),
              elevation: 0,
              title: const Text('Hasil LHR dan CESA'),
            ),
            body: const Center(
              child: Text(
                'Data tidak dapat dibaca.',
                style: TextStyle(
                  color: Color(0xFF482E29),
                ),
              ),
            ),
          );
        }

        final p = data.perhitungan;

        final totalLhr = data.kendaraan.fold<double>(
          0,
          (jum, k) => jum + k.lhrAwal,
        );

        return HasilLhrTampilan(
          namaJalan: p.namaJalan,

          parameter: [
            BarisLhr(
              'Tahun survei',
              '${p.tahunSurvei ?? '-'}',
            ),
            BarisLhr(
              'Jenis pekerjaan',
              _namaPekerjaan[p.jenisPekerjaan] ?? '-',
            ),
            BarisLhr(
              'Umur rencana (tahun)',
              '${p.umurRencana ?? '-'}',
            ),
            BarisLhr(
              'i (%)',
              _teks(p.i, (i) => formatFk(i * 100)),
            ),
            BarisLhr(
              'Jumlah lajur per arah',
              '${p.jumlahLajurPerArah ?? '-'}',
            ),
            BarisLhr(
              'DD',
              _teks(p.dd, formatFk),
            ),
            BarisLhr(
              'DL',
              _teks(p.dl, formatFk),
            ),
          ],

          ringkasan: [
            BarisLhr(
              'Total LHR awal (kendaraan/hari)',
              formatCesa(totalLhr),
            ),
            BarisLhr(
              'R1',
              _teks(p.r1, formatHo),
            ),
            BarisLhr(
              'R2',
              _teks(p.r2, formatHo),
            ),
            BarisLhr(
              'CESA (ESA)',
              _teks(p.cesa, formatCesa),
            ),
            BarisLhr(
              'Drencana (mm)',
              _teks(p.drencanaMm, formatDb),
            ),
          ],

          rumus: const [
            rumusR1,
            rumusR2,
            rumusLhrAkhir,
            rumusEsa1,
            rumusEsa2,
            rumusCesa,
            rumusDrencana,
          ],

          kendaraan: [
            for (final k in data.kendaraan)
              KendaraanLhrTampilan(
                judul: '${k.kode} - ${k.jenis ?? ''}',
                baris: [
                  BarisLhr(
                    'VDF faktual',
                    _teks(k.vdfFaktual, formatHo),
                  ),
                  BarisLhr(
                    'VDF normal',
                    _teks(k.vdfNormal, formatHo),
                  ),
                  BarisLhr(
                    'LHR awal',
                    _teks(k.lhrAwal, formatCesa),
                  ),
                  BarisLhr(
                    'LHR akhir',
                    _teks(k.lhrAkhir, formatCesa),
                  ),
                  BarisLhr(
                    'ESA1',
                    _teks(k.esa1, formatCesa),
                  ),
                  BarisLhr(
                    'ESA2',
                    _teks(k.esa2, formatCesa),
                  ),
                ],
              ),
          ],
        );
      },
    );
  }
}
