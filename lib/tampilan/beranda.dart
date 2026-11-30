import 'package:flutter/material.dart';

class BerandaTampilan extends StatelessWidget {
  const BerandaTampilan({
    super.key,
    required this.onPerhitunganBaru,
    required this.onRiwayat,
    required this.onPengaturan,
  });

  final VoidCallback onPerhitunganBaru;
  final VoidCallback onRiwayat;
  final VoidCallback onPengaturan;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kalkulator Overlay Jalan')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            Text(
              'Kalkulator Overlay Jalan',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'Menghitung tebal lapis tambah (Ho) dari data Benkelman Beam '
              'dan LHR. Aplikasi ini berjalan offline, dan data hanya '
              'tersimpan di perangkat ini.',
            ),
            const SizedBox(height: 4),
            const Text(
              'Prototipe. Hasil belum disahkan tenaga teknis.',
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: onPerhitunganBaru,
              child: const Text('Perhitungan Baru'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(onPressed: onRiwayat, child: const Text('Riwayat')),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: onPengaturan,
              child: const Text('Pengaturan'),
            ),
          ],
        ),
      ),
    );
  }
}
