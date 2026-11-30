import 'package:flutter_test/flutter_test.dart';
import 'package:kalkulator_overlay/rumus/pembulatan.dart';

void main() {
  test('Tb tampil 2 desimal', () {
    expect(formatTb(36.05), '36,05');
    expect(formatTb(22.8), '22,80');
  });
  test('Tt memakai koma dan 1 desimal', () {
    expect(formatTt(40.9), '40,9');
  });

  test('Tb 36,05 dibulatkan ke atas menjadi 36,1 hanya untuk tampilan', () {
    // Nilai internal tetap 36,05 di rumus. Ini hanya teks di layar.
    expect(formatTt(36.05), '36,1');
  });

  test('TL 4 desimal', () {
    expect(formatTl(40.3167), '40,3167');
  });

  test('Ft 3 desimal', () {
    expect(formatFt(0.89947), '0,899');
  });

  test('dB 3 desimal', () {
    expect(formatDb(0.73372), '0,734');
  });

  test('FK 2 desimal dibulatkan ke atas pada 5', () {
    expect(formatFk(12.345), '12,35');
  });

  test('nol tidak diberi tanda minus', () {
    expect(formatFk(0), '0,00');
    expect(formatFk(-0.001), '0,00');
  });

  test('Ho negatif memakai tanda minus', () {
    expect(formatHo(-3.5), '-3,50');
  });

  test('CESA memakai pemisah ribuan titik tanpa desimal', () {
    expect(formatCesa(804000), '804.000');
    expect(formatCesa(1234567.4), '1.234.567');
  });

  test('angka di bawah seribu tidak diberi pemisah', () {
    expect(formatCesa(999), '999');
  });
}
