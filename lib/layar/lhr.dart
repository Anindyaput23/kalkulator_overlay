
import 'package:flutter/material.dart';

import '../data/perhitungan_dao.dart';
import '../layanan/perhitungan.dart';
import '../rumus/pembulatan.dart';
import '../tampilan/lhr.dart';
import '../validasi/validasi_input.dart';
import 'hasil_overlay.dart';

const Map<String, String> _namaPekerjaan = {
  'pb': 'Pembangunan (PB)',
  'pn': 'Peningkatan (PN)',
  'pm': 'Pemeliharaan (PM)',
};

class LhrLayar extends StatefulWidget {
  const LhrLayar({
    super.key,
    required this.layanan,
    required this.dao,
    required this.idPerhitungan,
  });

  final PerhitunganLayanan layanan;
  final PerhitunganDao dao;
  final String idPerhitungan;

  @override
  State<LhrLayar> createState() => _LhrLayarState();
}

class _LhrLayarState extends State<LhrLayar> {
  final _tahunCtrl = TextEditingController();
  final _ddCtrl = TextEditingController();
  final Map<String, TextEditingController> _lhrCtrl = {};

  late String _kategori;

  String _jenis = 'pn';
  int _lajur = 2;

  bool _memuat = true;
  bool _sedangHitung = false;

  @override
  void initState() {
    super.initState();

    final acuan = widget.layanan.acuan;
    _kategori = acuan.pertumbuhan.keys.first;

    for (final v in acuan.vdf) {
      _lhrCtrl[v.kode] = TextEditingController();
    }

    _muat();
  }

  @override
  void dispose() {
    _tahunCtrl.dispose();
    _ddCtrl.dispose();

    for (final c in _lhrCtrl.values) {
      c.dispose();
    }

    super.dispose();
  }

  Future<void> _muat() async {
    final detail = await widget.dao.ambilDetail(widget.idPerhitungan);

    if (!mounted) return;

    if (detail == null) {
      _pesan('Perhitungan tidak ditemukan.');
      Navigator.pop(context);
      return;
    }

    final p = detail.perhitungan;

    setState(() {
      _tahunCtrl.text =
          (p.tahunSurvei ?? DateTime.now().year).toString();

      _ddCtrl.text = formatFk(p.dd ?? 0.5);

      _jenis = p.jenisPekerjaan ?? _jenis;
      _kategori = p.kategoriPertumbuhan ?? _kategori;
      _lajur = p.jumlahLajurPerArah ?? _lajur;

      for (final k in detail.kendaraan) {
        final c = _lhrCtrl[k.kode];

        if (c != null && k.lhrAwal > 0) {
          c.text = k.lhrAwal.toInt().toString();
        }
      }

      _memuat = false;
    });
  }

  double? _angka(String teks) {
    return double.tryParse(
      teks.trim().replaceAll(',', '.'),
    );
  }

  void _pesan(String teks) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(teks)),
    );
  }

  Future<void> _hitung() async {
    if (_sedangHitung) return;

    final lhr = <String, int>{};

    for (final e in _lhrCtrl.entries) {
      final teks = e.value.text.trim();

      if (teks.isEmpty) continue;

      final n = int.tryParse(teks);

      if (n == null || n < 0) {
        _pesan(
          'LHR kode ${e.key} harus bilangan bulat, 0 atau lebih.',
        );
        return;
      }

      lhr[e.key] = n;
    }

    final tahun = int.tryParse(_tahunCtrl.text.trim());
    final dd = _angka(_ddCtrl.text);

    if (tahun == null || dd == null) {
      _pesan('Tahun survei dan DD harus berupa angka.');
      return;
    }

    setState(() => _sedangHitung = true);

    try {
      await widget.layanan.simpanLhr(
        widget.idPerhitungan,
        InputLhr(
          tahunSurvei: tahun,
          lhrAwal: lhr,
          jenisPekerjaan: _jenis,
          kategoriPertumbuhan: _kategori,
          jumlahLajurPerArah: _lajur,
          dd: dd,
        ),
        waktu: DateTime.now(),
      );

      if (!mounted) return;

      await Navigator.push<void>(
        context,
        MaterialPageRoute(
          builder: (_) => HasilOverlayLayar(
            layanan: widget.layanan,
            dao: widget.dao,
            idPerhitungan: widget.idPerhitungan,
          ),
        ),
      );
    } on ValidasiGagalException catch (e) {
      _pesan(e.toString());
    } on StateError catch (e) {
      _pesan(e.message.toString());
    } catch (_) {
      _pesan('Gagal menghitung. Coba lagi.');
    } finally {
      if (mounted) {
        setState(() => _sedangHitung = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final acuan = widget.layanan.acuan;

    return LhrTampilan(
      memuat: _memuat,
      sedangHitung: _sedangHitung,
      tahunCtrl: _tahunCtrl,
      ddCtrl: _ddCtrl,

      jenisDipilih: _jenis,
      jenisItems: {
        for (final e in _namaPekerjaan.entries)
          e.key:
              '${e.value} · ${acuan.umurRencana[e.key] ?? '-'} tahun',
      },

      kategoriDipilih: _kategori,
      kategoriItems: {
        for (final e in acuan.pertumbuhan.entries)
          e.key: '${e.key} (${formatFk(e.value * 100)}%)',
      },

      lajurDipilih: _lajur,
      lajurItems: {
        for (var n = 1; n <= 4; n++)
          n: '$n lajur (DL ${formatFk(acuan.dlPerLajur[n] ?? 0)})',
      },

      kodeItems: [
        for (final v in acuan.vdf)
          KodeLhrItem(
            kode: v.kode,
            label: '${v.kode} · ${v.nama}',
            controller: _lhrCtrl[v.kode]!,
          ),
      ],

      onJenisBerubah: (v) {
        setState(() => _jenis = v ?? _jenis);
      },
      onKategoriBerubah: (v) {
        setState(() => _kategori = v ?? _kategori);
      },
      onLajurBerubah: (v) {
        setState(() => _lajur = v ?? _lajur);
      },
      onHitung: _hitung,
    );
  }
}
