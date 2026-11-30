import 'package:flutter/material.dart';

class PengaturanTampilan extends StatelessWidget {
  const PengaturanTampilan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Pengaturan belum tersedia.'),
      ),
    );
  }
}