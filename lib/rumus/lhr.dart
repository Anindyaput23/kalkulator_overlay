import 'dart:math' as math;

// Rumus LHR dan umur rencana.

/// R2 
const double r2 = 1;

/// R1 = [(1 + i)^(n − 1) − 1] ÷ i. Jika i = 0, R1 = n − 1.
double hitungR1(double i, int umurRencana) {
  if (umurRencana < 1) {
    throw ArgumentError('Umur rencana harus minimal 1 tahun.');
  }
  if (i == 0) return (umurRencana - 1).toDouble();
  return (math.pow(1 + i, umurRencana - 1).toDouble() - 1) / i;
}

/// LHR akhir = LHR awal × (1 + i)^(n − 1).
double hitungLhrAkhir(double lhrAwal, double i, int umurRencana) {
  if (umurRencana < 1) {
    throw ArgumentError('Umur rencana harus minimal 1 tahun.');
  }
  return lhrAwal * math.pow(1 + i, umurRencana - 1).toDouble();
}

/// ESA1 = LHR awal × VDF faktual × 365 × R1 × DD × DL.
double hitungEsa1({
  required double lhrAwal,
  required double vdfFaktual,
  required double r1,
  required double dd,
  required double dl,
  required double hariPerTahun,
}) => lhrAwal * vdfFaktual * hariPerTahun * r1 * dd * dl;

/// ESA2 = LHR akhir × VDF normal × 365 × R2 × DD × DL.
double hitungEsa2({
  required double lhrAkhir,
  required double vdfNormal,
  required double r2Nilai,
  required double dd,
  required double dl,
  required double hariPerTahun,
}) => lhrAkhir * vdfNormal * hariPerTahun * r2Nilai * dd * dl;

/// Menghitung LHR akhir, ESA1, dan ESA2 untuk satu kode kendaraan.
({double lhrAkhir, double esa1, double esa2}) hitungEsaSatuKode({
  required double lhrAwal,
  required double vdfFaktual,
  required double vdfNormal,
  required double i,
  required int umurRencana,
  required double dd,
  required double dl,
  required double hariPerTahun,
}) {
  final r1Nilai = hitungR1(i, umurRencana);
  final lhrAkhir = hitungLhrAkhir(lhrAwal, i, umurRencana);
  final esa1 = hitungEsa1(
    lhrAwal: lhrAwal,
    vdfFaktual: vdfFaktual,
    r1: r1Nilai,
    dd: dd,
    dl: dl,
    hariPerTahun: hariPerTahun,
  );
  final esa2 = hitungEsa2(
    lhrAkhir: lhrAkhir,
    vdfNormal: vdfNormal,
    r2Nilai: r2,
    dd: dd,
    dl: dl,
    hariPerTahun: hariPerTahun,
  );
  return (lhrAkhir: lhrAkhir, esa1: esa1, esa2: esa2);
}

/// CESA = Σ(ESA1 + ESA2) seluruh kode, tanpa pembulatan internal.
double hitungCesa(List<double> esaList) {
  var total = 0.0;
  for (final esa in esaList) {
    total += esa;
  }
  return total;
}

/// Drencana = 22,208 × CESA^(−0,2307), dalam mm.
double hitungDrencana(double cesa) {
  if (cesa <= 0) {
    throw ArgumentError('CESA harus lebih dari 0 untuk menghitung Drencana.');
  }
  return 22.208 * math.pow(cesa, -0.2307).toDouble();
}
