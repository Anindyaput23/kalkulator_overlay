import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:kalkulator_overlay/rumus/overlay.dart';

void main() {
  test('Dwakil sama dengan Drencana menghasilkan O01 (batas inklusif)', () {
    expect(keputusanOverlay(2.0, 2.0), 'O01');
  });

  test('Dwakil lebih kecil dari Drencana menghasilkan O01', () {
    expect(keputusanOverlay(1.5, 2.0), 'O01');
  });

  test('Dwakil lebih besar dari Drencana menghasilkan O02', () {
    expect(keputusanOverlay(2.5, 2.0), 'O02');
  });

  test('Ho tidak dihitung untuk O01 (TC-10)', () {
    expect(hitungHo(1.5, 2.0), isNull);
    expect(hitungHo(2.0, 2.0), isNull);
  });

  test('Ho untuk O02 sama dengan rumus PRD bagian 10', () {
    // Dwakil = 2, Drencana = 1: Ho ≈ 12,2094 cm
    final hasil = hitungHo(2.0, 1.0);
    final harapan = (math.log(1.0364) + math.log(2.0) - math.log(1.0)) / 0.0597;
    expect(hasil, isNotNull);
    expect(hasil!, closeTo(harapan, 1e-9));
    expect(hasil, closeTo(12.2094, 1e-3)); // nilai cek manual dengan kalkulator
  });

  test(
    'Ho bernilai nol saat Dwakil ÷ Drencana = 1 ÷ 1,0364 dan dikalikan balik',
    () {
      // ln(1,0364) + ln(Dwakil) − ln(Drencana) = 0 jika Dwakil = Drencana ÷ 1,0364
      // Kasus ini di bawah batas O02, jadi Ho null. Tes ini memastikan
      // batas diuji di sisi O01.
      expect(hitungHo(1.0, 1.0364), isNull);
    },
  );

  test('Dwakil atau Drencana nol atau negatif ditolak', () {
    expect(() => keputusanOverlay(0, 2), throwsArgumentError);
    expect(() => keputusanOverlay(2, 0), throwsArgumentError);
    expect(() => hitungHo(-1, 2), throwsArgumentError);
    expect(() => hitungHo(2, -1), throwsArgumentError);
  });
}
