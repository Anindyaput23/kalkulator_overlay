import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> bacaJson(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

void main() {
  test('DL Tabel 4.2 sesuai PRD: 1 lajur 1,00, 4 lajur 0,50', () {
    final data = bacaJson('assets/acuan/dl_tabel_4_2_v1.json')['data'] as List;
    expect((data[0] as Map)['dl'], 1.00);
    expect((data[3] as Map)['dl'], 0.50);
    expect(data.length, 4);
  });

  test('pertumbuhan sesuai PRD: 4,80%, 3,50%, 1,00%', () {
    final data = bacaJson('assets/acuan/pertumbuhan_v1.json')['data'] as List;
    expect(data.length, 3);
    expect((data[0] as Map)['i'], 0.048);
    expect((data[1] as Map)['i'], 0.035);
    expect((data[2] as Map)['i'], 0.010);
  });

  test('umur rencana sesuai PRD: PB 10, PN 10, PM 5', () {
    final data = bacaJson('assets/acuan/umur_rencana_v1.json')['data'] as List;
    expect((data[0] as Map)['umur_rencana'], 10);
    expect((data[1] as Map)['umur_rencana'], 10);
    expect((data[2] as Map)['umur_rencana'], 5);
  });
}
