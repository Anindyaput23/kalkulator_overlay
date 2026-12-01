import 'package:flutter/material.dart';

import '../data/perhitungan_dao.dart';
import '../layanan/perhitungan.dart';
import '../tampilan/beranda.dart';
import 'benkelman.dart';
import 'daftar_perhitungan.dart';
import 'data_ruas.dart';
import 'pengaturan.dart';
import '../layanan/pengaturan.dart';

class BerandaLayar extends StatelessWidget {
  const BerandaLayar({
    super.key,
    required this.layanan,
    required this.dao,
    required this.pengaturan,
  });

  final PerhitunganLayanan layanan;
  final PerhitunganDao dao;
  final PengaturanLayanan pengaturan;

  Future<void> _perhitunganBaru(BuildContext context) async {
    final idBaru = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => DataRuasLayar(layanan: layanan, dao: dao),
      ),
    );
    if (idBaru == null || !context.mounted) return;
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            BenkelmanLayar(layanan: layanan, dao: dao, idPerhitungan: idBaru),
      ),
    );
  }

  void _riwayat(BuildContext context) {
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => DaftarPerhitunganLayar(dao: dao, layanan: layanan),
      ),
    );
  }

  void _pengaturan(BuildContext context) {
    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => PengaturanLayar(pengaturan: pengaturan),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BerandaTampilan(
      onPerhitunganBaru: () => _perhitunganBaru(context),
      onRiwayat: () => _riwayat(context),
      onPengaturan: () => _pengaturan(context),
    );
  }
}
