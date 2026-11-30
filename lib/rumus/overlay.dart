import 'dart:math' as math;

// Rumus keputusan overlay dan tebal lapis tambah Ho. 

/// Konstanta pada rumus Ho.
const double konstantaLnHo = 1.0364;
const double pembagiHo = 0.0597;

/// Memastikan Dwakil dan Drencana positif. Jika tidak, overlay ditunda
void validasiNilaiOverlay(double dwakil, double drencana) {
  if (dwakil <= 0) {
    throw ArgumentError('Dwakil harus lebih dari 0.');
  }
  if (drencana <= 0) {
    throw ArgumentError('Drencana harus lebih dari 0.');
  }
}

/// Keputusan overlay.
/// - Dwakil ≤ Drencana: 'O01', tidak perlu overlay menurut kriteria ini.
/// - Dwakil > Drencana: 'O02', lanjut menghitung Ho.
String keputusanOverlay(double dwakil, double drencana) {
  validasiNilaiOverlay(dwakil, drencana);
  return dwakil > drencana ? 'O02' : 'O01';
}

/// Ho = [ln(1,0364) + ln(Dwakil) − ln(Drencana)] ÷ 0,0597, dalam cm.
double? hitungHo(double dwakil, double drencana) {
  validasiNilaiOverlay(dwakil, drencana);
  if (keputusanOverlay(dwakil, drencana) == 'O01') return null;
  return (math.log(konstantaLnHo) + math.log(dwakil) - math.log(drencana)) /
      pembagiHo;
}
