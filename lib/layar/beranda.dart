
import 'package:flutter/material.dart';

import '../data/perhitungan_dao.dart';
import '../model/perhitungan.dart';
import '../layanan/perhitungan.dart';
import '../layanan/pengaturan.dart';
import '../tampilan/beranda.dart';
import 'benkelman.dart';
import 'daftar_perhitungan.dart';
import 'data_ruas.dart';
import 'pengaturan.dart';

class BerandaLayar extends StatefulWidget {
  const BerandaLayar({
    super.key,
    required this.layanan,
    required this.dao,
    required this.pengaturan,
  });

  final PerhitunganLayanan layanan;
  final PerhitunganDao dao;
  final PengaturanLayanan pengaturan;

  @override
  State<BerandaLayar> createState() => _BerandaLayarState();
}

class _BerandaLayarState extends State<BerandaLayar> {
  List<Perhitungan> _daftarPerhitungan = [];
  bool _memuat = true;

  @override
  void initState() {
    super.initState();
    _muatPerhitungan();
  }

  Future<void> _muatPerhitungan() async {
    try {
      final data = await widget.dao.ambilSemua();

      if (!mounted) return;

      setState(() {
        _daftarPerhitungan = data;
        _memuat = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _memuat = false;
      });

      debugPrint('Gagal memuat perhitungan: $e');
    }
  }

  Future<void> _perhitunganBaru() async {
    final idBaru = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => DataRuasLayar(
          layanan: widget.layanan,
          dao: widget.dao,
        ),
      ),
    );

    if (idBaru == null || !mounted) {
      await _muatPerhitungan();
      return;
    }

    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => BenkelmanLayar(
          layanan: widget.layanan,
          dao: widget.dao,
          idPerhitungan: idBaru,
        ),
      ),
    );

    if (!mounted) return;
    await _muatPerhitungan();
  }

  Future<void> _riwayat() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => DaftarPerhitunganLayar(
          dao: widget.dao,
          layanan: widget.layanan,
        ),
      ),
    );

    if (!mounted) return;
    await _muatPerhitungan();
  }

  Future<void> _pengaturan() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => PengaturanLayar(
          pengaturan: widget.pengaturan,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BerandaTampilan(
      daftarPerhitungan: _daftarPerhitungan,
      sedangMemuat: _memuat,
      onPerhitunganBaru: _perhitunganBaru,
      onRiwayat: _riwayat,
      onPengaturan: _pengaturan,
    );
  }
}
