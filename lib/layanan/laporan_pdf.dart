import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../data/perhitungan_dao.dart';
import '../rumus/pembulatan.dart';

// Teks memakai huruf ASCII dan Latin-1 saja, karena font bawaan PDF
// tidak memuat simbol seperti ÷, ×, Σ, dan √.

const String _labelPrototipe =
    'Prototipe. Belum disahkan tenaga teknis. Metode CESA dan Drencana '
    'mengikuti praktik Excel/TA, belum disahkan sebagai rumus pedoman. '
    'Keputusan overlay dan Ho belum disahkan tenaga teknis.';

const Map<String, String> _namaKelas = {
  'arteri': 'Arteri',
  'kolektor': 'Kolektor',
  'lokal': 'Lokal',
};

const Map<String, String> _namaPekerjaan = {
  'pb': 'Pembangunan (PB)',
  'pn': 'Peningkatan (PN)',
  'pm': 'Pemeliharaan (PM)',
};

/// Nama file aman untuk diunduh, dari nama ruas.
String namaFileLaporan(String namaJalan) {
  final bersih = namaJalan.trim().replaceAll(RegExp(r'[^A-Za-z0-9]+'), '_');
  return 'laporan_${bersih.isEmpty ? 'ruas' : bersih}.pdf';
}

String _t(double? nilai, String Function(double) format) =>
    nilai == null ? '-' : format(nilai);

String _tanggal(DateTime t) =>
    '${t.day.toString().padLeft(2, '0')}/'
    '${t.month.toString().padLeft(2, '0')}/'
    '${t.year}';

pw.Widget _judulBagian(String judul) => pw.Padding(
  padding: const pw.EdgeInsets.only(top: 14, bottom: 6),
  child: pw.Text(
    judul,
    style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
  ),
);

pw.Widget _kv(String label, String nilai) => pw.Padding(
  padding: const pw.EdgeInsets.symmetric(vertical: 2),
  child: pw.Row(
    children: [
      pw.Expanded(
        flex: 3,
        child: pw.Text(label, style: const pw.TextStyle(fontSize: 9)),
      ),
      pw.Expanded(
        flex: 4,
        child: pw.Text(
          nilai,
          style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
        ),
      ),
    ],
  ),
);

pw.Widget _sel(String teks, {bool tebal = false}) => pw.Padding(
  padding: const pw.EdgeInsets.all(3),
  child: pw.Text(
    teks,
    style: pw.TextStyle(
      fontSize: 7.5,
      fontWeight: tebal ? pw.FontWeight.bold : pw.FontWeight.normal,
    ),
  ),
);

pw.Widget _tabel(List<String> header, List<List<String>> isi) {
  return pw.Table(
    border: pw.TableBorder.all(width: 0.5),
    children: [
      pw.TableRow(
        decoration: const pw.BoxDecoration(color: PdfColors.grey300),
        children: [for (final h in header) _sel(h, tebal: true)],
      ),
      for (final baris in isi)
        pw.TableRow(children: [for (final c in baris) _sel(c)]),
    ],
  );
}

pw.Widget _kotakTtd(String judul) => pw.Expanded(
  child: pw.Column(
    children: [
      pw.Text(judul, style: const pw.TextStyle(fontSize: 9)),
      pw.SizedBox(height: 50),
      pw.Container(height: 0.8, color: PdfColors.black),
      pw.SizedBox(height: 2),
      pw.Text('Nama dan tanda tangan', style: const pw.TextStyle(fontSize: 8)),
    ],
  ),
);

/// Membuat laporan PDF dari satu dokumen tersimpan.
Future<Uint8List> buatLaporanPdf(PerhitunganLengkap data) async {
  final doc = pw.Document();
  final p = data.perhitungan;
  final jumlahValid = data.titik.where((t) => t.statusTitik == 'valid').length;
  final totalLhr = data.kendaraan.fold<double>(0, (jum, k) => jum + k.lhrAwal);
  final o02 = p.keputusan == 'O02';
  final perbandingan = p.perbandingan == 'dwakil_gt_drencana'
      ? 'Dwakil > Drencana'
      : p.perbandingan == 'dwakil_le_drencana'
      ? 'Dwakil <= Drencana'
      : '-';

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(36),
      footer: (ctx) => pw.Text(
        'Halaman ${ctx.pageNumber} dari ${ctx.pagesCount}',
        style: const pw.TextStyle(fontSize: 8),
      ),
      build: (ctx) => [
        pw.Text(
          'Laporan Perhitungan Overlay Jalan',
          style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 4),
        pw.Text(p.namaJalan, style: const pw.TextStyle(fontSize: 12)),
        pw.SizedBox(height: 2),
        pw.Text(
          'Tanggal cetak: ${_tanggal(DateTime.now())}   Versi aturan: ${p.versiAturan}',
          style: const pw.TextStyle(fontSize: 8),
        ),
        pw.SizedBox(height: 8),
        pw.Container(
          padding: const pw.EdgeInsets.all(6),
          decoration: pw.BoxDecoration(border: pw.Border.all(width: 0.8)),
          child: pw.Text(
            _labelPrototipe,
            style: const pw.TextStyle(fontSize: 8),
          ),
        ),

        _judulBagian('1. Data ruas'),
        _kv('Nama ruas', p.namaJalan),
        _kv('Kelas jalan', _namaKelas[p.kelasJalan] ?? p.kelasJalan),
        _kv('HL (cm)', _t(p.hlCm, formatHo)),
        _kv('Beban acuan (ton)', formatHo(p.bebanAcuanTon)),

        _judulBagian('2. Benkelman Beam per STA'),
        _tabel(
          const [
            'STA',
            'Tu+Tp (C)',
            'Tt (C)',
            'Tb (C)',
            'TL (C)',
            'Ft',
            'Ca',
            'FKB-BB',
            'dB (mm)',
          ],
          [
            for (final t in data.titik)
              [
                t.sta,
                formatHo(t.tuC + t.tpC),
                _t(t.ttC, formatTt),
                _t(t.tbC, formatTb),
                _t(t.tlC, formatTl),
                _t(t.ft, formatFt),
                _t(t.ca, formatFk),
                _t(t.fkbBb, formatLendutan),
                _t(t.dbMm, formatDb),
              ],
          ],
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          'Titik dengan TL di luar 20-70 C tidak diteruskan dan Ft tidak dihitung.',
          style: const pw.TextStyle(fontSize: 7.5),
        ),
        _judulBagian('Statistik Benkelman'),
        _kv('Titik valid (n)', '$jumlahValid'),
        _kv('dR (mm)', _t(p.drMm, formatDb)),
        _kv('S (mm)', _t(p.sMm, formatDb)),
        _kv('FK (%)', _t(p.fkPercent, formatFk)),
        _kv('Status FK', p.statusFk ?? '-'),
        _kv('Dwakil (mm), k = 2', _t(p.dwakilMm, formatDb)),

        _judulBagian('3. LHR dan CESA'),
        _kv('Tahun survei', '${p.tahunSurvei ?? '-'}'),
        _kv('Jenis pekerjaan', _namaPekerjaan[p.jenisPekerjaan] ?? '-'),
        _kv('Umur rencana (tahun)', '${p.umurRencana ?? '-'}'),
        _kv('i (%)', _t(p.i, (i) => formatFk(i * 100))),
        _kv('Jumlah lajur per arah', '${p.jumlahLajurPerArah ?? '-'}'),
        _kv('DD', _t(p.dd, formatFk)),
        _kv('DL', _t(p.dl, formatFk)),
        pw.SizedBox(height: 6),
        _tabel(
          const [
            'Kode',
            'VDF faktual',
            'VDF normal',
            'LHR awal',
            'LHR akhir',
            'ESA1',
            'ESA2',
          ],
          [
            for (final k in data.kendaraan)
              [
                k.kode,
                _t(k.vdfFaktual, formatHo),
                _t(k.vdfNormal, formatHo),
                formatCesa(k.lhrAwal),
                _t(k.lhrAkhir, formatCesa),
                _t(k.esa1, formatCesa),
                _t(k.esa2, formatCesa),
              ],
          ],
        ),
        pw.SizedBox(height: 6),
        _kv('Total LHR awal (kendaraan/hari)', formatCesa(totalLhr)),
        _kv('R1', _t(p.r1, formatHo)),
        _kv('R2', _t(p.r2, formatHo)),
        _kv('CESA (ESA)', _t(p.cesa, formatCesa)),
        _kv('Drencana (mm)', _t(p.drencanaMm, formatDb)),

        _judulBagian('4. Overlay'),
        _kv('Dwakil (mm)', _t(p.dwakilMm, formatDb)),
        _kv('Drencana (mm)', _t(p.drencanaMm, formatDb)),
        _kv('Perbandingan', perbandingan),
        _kv('Keputusan', p.keputusan ?? '-'),
        if (o02)
          _kv(
            'Ho (cm), belum dikoreksi suhu rata-rata tahunan',
            _t(p.hoCm, formatHo),
          ),

        _judulBagian('5. Pengesahan'),
        pw.SizedBox(height: 6),
        pw.Row(
          children: [
            _kotakTtd('Disusun oleh'),
            pw.SizedBox(width: 24),
            _kotakTtd('Diperiksa oleh'),
            pw.SizedBox(width: 24),
            _kotakTtd('Disahkan oleh'),
          ],
        ),
      ],
    ),
  );

  return doc.save();
}
