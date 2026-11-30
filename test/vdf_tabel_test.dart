import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

List<Map<String, dynamic>> muatVdf() {
  final json = jsonDecode(
    File('assets/acuan/vdf_tabel_3_4_v1.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  return (json['data'] as List<dynamic>)
      .map((baris) => baris as Map<String, dynamic>)
      .toList();
}

void main() {
  final data = muatVdf();

  test('tabel berisi tepat 20 kode sesuai PRD 9.2', () {
    final kodeHarapan = [
      '1', '2', '3', '4', '5A', '5B', '6A', '6B', '7A1', '7A2',
      '7A3', '7B1', '7B2', '7B3', '7C1', '7C2A', '7C2B', '7C3', '7C4', '8',
    ];
    final kodeAda = data.map((baris) => baris['kode']).toList();
    expect(kodeAda, kodeHarapan);
  });

  test('kode 7A3 dan 7B3 ada (PRD 9.2)', () {
    expect(data.any((b) => b['kode'] == '7A3'), isTrue);
    expect(data.any((b) => b['kode'] == '7B3'), isTrue);
  });

  test('nilai beberapa kode sesuai tabel asli', () {
    Map<String, dynamic> cari(String kode) =>
        data.firstWhere((b) => b['kode'] == kode);

    expect(cari('5B')['vdf_faktual'], 1.3);
    expect(cari('6B')['vdf_normal'], 0.3);
    expect(cari('7C1')['vdf_faktual'], 15.3);
    expect(cari('7C1')['vdf_normal'], 9.5);
    expect(cari('8')['vdf_faktual'], 0);
  });

  test('semua VDF tidak negatif', () {
    for (final baris in data) {
      expect((baris['vdf_faktual'] as num) >= 0, isTrue, reason: baris['kode']);
      expect((baris['vdf_normal'] as num) >= 0, isTrue, reason: baris['kode']);
    }
  });
}