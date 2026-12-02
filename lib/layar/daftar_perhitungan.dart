
import 'package:flutter/material.dart';

import '../data/perhitungan_dao.dart';
import '../layanan/perhitungan.dart';
import '../model/perhitungan.dart';
import '../tampilan/daftar_perhitungan.dart';
import 'benkelman.dart';
import 'data_ruas.dart';
import 'hasil_benkelman.dart';
import 'hasil_overlay.dart';
import 'lhr.dart';

class DaftarPerhitunganLayar extends StatefulWidget {
  const DaftarPerhitunganLayar({
    super.key,
    required this.dao,
    required this.layanan,
  });

  final PerhitunganDao dao;
  final PerhitunganLayanan layanan;

  @override
  State<DaftarPerhitunganLayar> createState() =>
      _DaftarPerhitunganLayarState();
}

class _DaftarPerhitunganLayarState
    extends State<DaftarPerhitunganLayar> {
  late Future<List<Perhitungan>> _daftar;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  void _muat() {
    _daftar = widget.dao.ambilSemua();
  }

  void _pesan(String teks) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(teks)),
    );
  }

  Future<void> _hapus(Perhitungan p) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus perhitungan'),
        content: const Text(
          'Hapus perhitungan ini beserta seluruh titik dan data LHR-nya?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (yakin != true) return;

    try {
      await widget.dao.hapus(p.id);
    } catch (_) {
      _pesan('Gagal menghapus. Coba lagi.');
      return;
    }

    if (!mounted) return;
    setState(_muat);
  }

  Future<void> _edit(Perhitungan p) async {
    if (p.statusTahap != 'data_ruas') {
      final lanjut = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Edit data ruas'),
          content: const Text(
            'Hasil Benkelman dan LHR akan dihitung ulang '
            'setelah data ruas disimpan. Lanjutkan?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Lanjut'),
            ),
          ],
        ),
      );

      if (lanjut != true) return;
    }

    if (!mounted) return;

    final idHasil = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => DataRuasLayar(
          layanan: widget.layanan,
          dao: widget.dao,
          idPerhitungan: p.id,
        ),
      ),
    );

    if (!mounted) return;

    setState(_muat);

    if (idHasil != null) {
      await _bukaBenkelman(idHasil);
    }
  }

  Future<void> _tambah() async {
    final idBaru = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => DataRuasLayar(
          layanan: widget.layanan,
          dao: widget.dao,
        ),
      ),
    );

    if (!mounted) return;

    setState(_muat);

    if (idBaru != null) {
      await _bukaBenkelman(idBaru);
    }
  }

  Future<void> _bukaBenkelman(String id) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => BenkelmanLayar(
          layanan: widget.layanan,
          dao: widget.dao,
          idPerhitungan: id,
        ),
      ),
    );

    if (!mounted) return;
    setState(_muat);
  }

  Future<void> _bukaHasil(String id) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => HasilBenkelmanLayar(
          layanan: widget.layanan,
          dao: widget.dao,
          idPerhitungan: id,
        ),
      ),
    );

    if (!mounted) return;
    setState(_muat);
  }

  Future<void> _bukaLhr(String id) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => LhrLayar(
          layanan: widget.layanan,
          dao: widget.dao,
          idPerhitungan: id,
        ),
      ),
    );

    if (!mounted) return;
    setState(_muat);
  }

  Future<void> _bukaOverlay(String id) async {
    await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => HasilOverlayLayar(
          layanan: widget.layanan,
          dao: widget.dao,
          idPerhitungan: id,
        ),
      ),
    );

    if (!mounted) return;
    setState(_muat);
  }

  Future<void> _bukaDetail(Perhitungan p) async {
    if (p.statusTahap == 'data_ruas') {
      await _bukaBenkelman(p.id);
    } else if (p.statusTahap == 'benkelman') {
      if (p.dwakilMm == null) {
        await _bukaHasil(p.id);
      } else {
        await _bukaLhr(p.id);
      }
    } else if (p.statusTahap == 'lhr') {
      await _bukaLhr(p.id);
    } else if (p.statusTahap == 'selesai') {
      await _bukaOverlay(p.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Perhitungan>>(
      future: _daftar,
      builder: (context, snap) {
        final memuat =
            snap.connectionState != ConnectionState.done;
        final galat = snap.hasError;
        final daftar = snap.data ?? const <Perhitungan>[];

        return DaftarPerhitunganTampilan(
          memuat: memuat,
          galat: galat,
          items: [
            for (final p in daftar)
              ItemDaftar(
                id: p.id,
                judul: p.namaJalan,
                subjudul:
                    '${_labelTahap(p.statusTahap)} · '
                    '${_formatTanggal(p.createdAt)}',
              ),
          ],
          onBuka: (id) {
            _bukaDetail(
              daftar.firstWhere((p) => p.id == id),
            );
          },
          onEdit: (id) {
            _edit(
              daftar.firstWhere((p) => p.id == id),
            );
          },
          onHapus: (id) {
            _hapus(
              daftar.firstWhere((p) => p.id == id),
            );
          },
          onTambah: _tambah,
        );
      },
    );
  }
}

String _labelTahap(String statusTahap) {
  switch (statusTahap) {
    case 'data_ruas':
      return 'Data Ruas';
    case 'benkelman':
      return 'Benkelman';
    case 'lhr':
      return 'LHR';
    case 'selesai':
      return 'Selesai';
    default:
      return 'Tidak dikenal';
  }
}

String _formatTanggal(String iso) {
  final d = DateTime.tryParse(iso);

  if (d == null) return '';

  final dd = d.day.toString().padLeft(2, '0');
  final mm = d.month.toString().padLeft(2, '0');

  return '$dd/$mm/${d.year}';
}
