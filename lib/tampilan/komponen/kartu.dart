import 'package:flutter/material.dart';

class Kartu extends StatelessWidget {
  const Kartu({super.key, required this.judul, required this.isi});

  final String judul;
  final List<Widget> isi;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(judul, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            ...isi,
          ],
        ),
      ),
    );
  }
}
