import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import 'data/basis_data.dart';
import 'data/perhitungan_dao.dart';
import 'data/tabel_acuan.dart';
import 'layanan/perhitungan.dart';
import 'layar/beranda.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Jika tabel acuan rusak, aplikasi berhenti di sini, bukan di tengah perhitungan.
  final db = await bukaBasisData();
  final dao = PerhitunganDao(db);
  final acuan = await TabelAcuan.muat((path) => rootBundle.loadString(path));
  final layanan = PerhitunganLayanan(dao: dao, acuan: acuan);

  runApp(KalkulatorOverlayApp(layanan: layanan, dao: dao));
}

class KalkulatorOverlayApp extends StatelessWidget {
  const KalkulatorOverlayApp({
    super.key,
    required this.layanan,
    required this.dao,
  });

  final PerhitunganLayanan layanan;
  final PerhitunganDao dao;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Overlay Jalan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: BerandaLayar(layanan: layanan, dao: dao),
    );
  }
}
