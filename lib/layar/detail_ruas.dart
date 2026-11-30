import 'package:flutter/material.dart';

import '../data/perhitungan_dao.dart';
import '../tampilan/detail_ruas.dart';

class DetailRuasLayar extends StatelessWidget {
  const DetailRuasLayar({
    super.key,
    required this.dao,
    required this.idPerhitungan,
  });

  final PerhitunganDao dao;
  final String idPerhitungan;

  static const Map<String, String> _labelKelas = {
    'arteri': 'Arteri',
    'kolektor': 'Kolektor',
    'lokal': 'Lokal',
  };

  static const Map<String, String> _labelTahap = {
    'data_ruas': 'Data Ruas',
    'benkelman': 'Benkelman',
    'lhr': 'LHR',
    'selesai': 'Selesai',
  };

  String _angka(double nilai) => nilai.toStringAsFixed(2).replaceAll('.', ',');

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PerhitunganLengkap?>(
      future: dao.ambilDetail(idPerhitungan),
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return Scaffold(
            appBar: AppBar(title: const Text('Detail Data Ruas')),
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        final p = snap.data?.perhitungan;
        if (snap.hasError || p == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Detail Data Ruas')),
            body: const Center(child: Text('Data tidak dapat dibaca.')),
          );
        }

        return DetailRuasTampilan(
          namaJalan: p.namaJalan,
          kartuRuas: [
            BarisDetail('Nama ruas', p.namaJalan),
            BarisDetail(
              'Kelas jalan',
              _labelKelas[p.kelasJalan] ?? p.kelasJalan,
            ),
            BarisDetail('HL (cm)', p.hlCm == null ? '-' : _angka(p.hlCm!)),
            BarisDetail('Beban acuan (ton)', _angka(p.bebanAcuanTon)),
          ],
          kartuStatus: [
            BarisDetail('Tahap', _labelTahap[p.statusTahap] ?? p.statusTahap),
            BarisDetail('Dibuat', p.createdAt),
            BarisDetail('Terakhir diubah', p.updatedAt),
          ],
        );
      },
    );
  }
}
