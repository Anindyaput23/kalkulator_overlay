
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

const Color _warnaDialog = Color(0xFF342A25);
const Color _warnaKartuDialog = Color(0xFF493831);
const Color _warnaKrem = Color(0xFFFFFAF6);
const Color _warnaTeksDialog = Color(0xFFE8D8CE);
const Color _warnaMutedDialog = Color(0xFFBFA99D);
const Color _warnaTerracotta = Color(0xFFB9614C);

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

  // NOTIFIKASI
  void _pesan(String teks) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: _warnaDialog,
          elevation: 8,
          duration: const Duration(seconds: 3),
          margin: const EdgeInsets.fromLTRB(18, 0, 18, 20),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: _warnaTerracotta,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.error_outline_rounded,
                  color: _warnaKrem,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Terjadi Kesalahan',
                      style: TextStyle(
                        color: _warnaKrem,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      teks,
                      style: const TextStyle(
                        color: _warnaTeksDialog,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context)
                      .hideCurrentSnackBar();
                },
                icon: const Icon(
                  Icons.close_rounded,
                  color: _warnaMutedDialog,
                  size: 19,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 28,
                  minHeight: 28,
                ),
              ),
            ],
          ),
        ),
      );
  }

  // DIALOG HAPUS
  Future<void> _hapus(Perhitungan p) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _warnaDialog,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        title: const Text(
          'Hapus Perhitungan?',
          style: TextStyle(
            color: _warnaKrem,
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
        content: const Text(
          'Hapus perhitungan ini beserta seluruh titik dan data LHR-nya?',
          style: TextStyle(
            color: _warnaTeksDialog,
            fontSize: 13,
            height: 1.6,
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(
              'Batal',
              style: TextStyle(
                color: _warnaMutedDialog,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: _warnaTerracotta,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(
              'Hapus',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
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

  // DIALOG KONFIRMASI EDIT
  Future<void> _edit(Perhitungan p) async {
    if (p.statusTahap != 'data_ruas') {
      final lanjut = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => Dialog(
          backgroundColor: _warnaDialog,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Edit Data Ruas',
                  style: TextStyle(
                    color: _warnaKrem,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Konfirmasi perubahan data',
                  style: TextStyle(
                    color: _warnaMutedDialog,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Kamu akan mengubah data ruas jalan ini. '
                  'Hasil Benkelman dan LHR akan dihitung ulang '
                  'setelah data disimpan.',
                  style: TextStyle(
                    color: _warnaTeksDialog,
                    fontSize: 13,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: _warnaKartuDialog,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        color: _warnaTerracotta,
                        size: 19,
                      ),
                      SizedBox(width: 9),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Informasi',
                              style: TextStyle(
                                color: _warnaKrem,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Pastikan data yang dimasukkan sudah benar '
                              'sebelum melanjutkan.',
                              style: TextStyle(
                                color: _warnaMutedDialog,
                                fontSize: 11,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      child: const Text(
                        'Batal',
                        style: TextStyle(
                          color: _warnaMutedDialog,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: _warnaTerracotta,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.pop(ctx, true),
                      child: const Text(
                        'Lanjutkan',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
