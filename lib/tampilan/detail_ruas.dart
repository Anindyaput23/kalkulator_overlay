import 'package:flutter/material.dart';

class BarisDetail {
  const BarisDetail(this.label, this.nilai);

  final String label;
  final String nilai;
}

class DetailRuasTampilan extends StatelessWidget {
  const DetailRuasTampilan({
    super.key,
    required this.namaJalan,
    required this.kartuRuas,
    required this.kartuStatus,
  });

  final String namaJalan;
  final List<BarisDetail> kartuRuas;
  final List<BarisDetail> kartuStatus;

  Widget _baris(BarisDetail b) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(b.label)),
          Text(b.nilai, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Data Ruas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(namaJalan, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(children: [for (final b in kartuRuas) _baris(b)]),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(children: [for (final b in kartuStatus) _baris(b)]),
            ),
          ),
        ],
      ),
    );
  }
}
