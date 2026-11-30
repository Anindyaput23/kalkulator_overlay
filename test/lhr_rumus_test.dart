import 'package:flutter_test/flutter_test.dart';
import 'package:kalkulator_overlay/rumus/lhr.dart';

void main() {
  // Semua angka harapan dihitung tangan dari rumus PRD 9.3.

  test('R1 dengan i = 0 sama dengan n − 1', () {
    expect(hitungR1(0, 10), 9);
    expect(hitungR1(0, 5), 4);
  });

  test('R1 dengan i = 0,05 dan n = 10', () {
    // R1 = (1,05^9 − 1) ÷ 0,05 = 11,026564
    expect(hitungR1(0.05, 10), closeTo(11.026564, 1e-4));
  });

  test('LHR akhir dengan i = 0 sama dengan LHR awal', () {
    expect(hitungLhrAkhir(1000, 0, 10), 1000);
  });

  test('ESA1 dan ESA2 untuk satu kode dengan i = 0', () {
    // ESA1 = 1000 × 0,5 × 365 × 9 × 0,5 × 0,8 = 657.000
    // ESA2 = 1000 × 1,0 × 365 × 1 × 0,5 × 0,8 = 146.000
    final hasil = hitungEsaSatuKode(
      lhrAwal: 1000,
      vdfFaktual: 0.5,
      vdfNormal: 1.0,
      i: 0,
      umurRencana: 10,
      dd: 0.5,
      dl: 0.8,
      hariPerTahun: 365,
    );
    expect(hasil.lhrAkhir, 1000);
    expect(hasil.esa1, closeTo(657000, 1e-6));
    expect(hasil.esa2, closeTo(146000, 1e-6));
  });

  test('LHR 0 menghasilkan ESA 0 (TC-08)', () {
    final hasil = hitungEsaSatuKode(
      lhrAwal: 0,
      vdfFaktual: 0.5,
      vdfNormal: 1.0,
      i: 0.05,
      umurRencana: 10,
      dd: 0.5,
      dl: 0.8,
      hariPerTahun: 365,
    );
    expect(hasil.esa1, 0);
    expect(hasil.esa2, 0);
  });

  test('CESA adalah jumlah seluruh ESA', () {
    expect(hitungCesa([657000, 146000, 0, 1000]), closeTo(804000, 1e-6));
  });

  test('Drencana untuk CESA = 1 sama dengan 22,208', () {
    expect(hitungDrencana(1), closeTo(22.208, 1e-9));
  });

  test('Drencana menolak CESA nol atau negatif', () {
    expect(() => hitungDrencana(0), throwsArgumentError);
    expect(() => hitungDrencana(-5), throwsArgumentError);
  });
}
