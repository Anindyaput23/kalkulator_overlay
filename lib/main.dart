
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import 'data/basis_data.dart';
import 'data/pengaturan_dao.dart';
import 'data/perhitungan_dao.dart';
import 'data/tabel_acuan.dart';

import 'layanan/pengaturan.dart';
import 'layanan/perhitungan.dart';

import 'layar/beranda.dart';
import 'layar/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = await bukaBasisData();
  final dao = PerhitunganDao(db);

  final acuan = await TabelAcuan.muat(
    (path) => rootBundle.loadString(path),
  );

  final layanan = PerhitunganLayanan(
    dao: dao,
    acuan: acuan,
  );

  final pengaturan = PengaturanLayanan(
    dao: PengaturanDao(db),
  );

  await pengaturan.muat();

  runApp(
    KalkulatorOverlayApp(
      layanan: layanan,
      dao: dao,
      pengaturan: pengaturan,
    ),
  );
}

class KalkulatorOverlayApp extends StatelessWidget {
  const KalkulatorOverlayApp({
    super.key,
    required this.layanan,
    required this.dao,
    required this.pengaturan,
  });

  final PerhitunganLayanan layanan;
  final PerhitunganDao dao;
  final PengaturanLayanan pengaturan;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: pengaturan.ukuranTeks,
      builder: (context, indeks, _) {
        return MaterialApp(
          title: 'Siperjal',
          debugShowCheckedModeBanner: false,

          theme: ThemeData(
            colorSchemeSeed: const Color(0xFFA44938),
            useMaterial3: true,
          ),

          builder: (context, child) {
            final media = MediaQuery.of(context);

            return MediaQuery(
              data: media.copyWith(
                textScaler: TextScaler.linear(
                  skalaTeks[indeks],
                ),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },

          // HALAMAN PERTAMA: SPLASH SCREEN
          home: SplashScreen(
            nextPage: BerandaLayar(
              layanan: layanan,
              dao: dao,
              pengaturan: pengaturan,
            ),
          ),
        );
      },
    );
  }
}
