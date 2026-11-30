// Teks rumus untuk ditampilkan di layar. Hanya teks. Perhitungan tetap di lib/rumus/.

const String rumusTuTp = 'X = Tu + Tp';
const String rumusTt =
    'Tt = interpolasi linier, kolom 5 cm (tanpa pembulatan)';
const String rumusTb =
    'Tb = interpolasi linier, kolom 10 cm (tanpa pembulatan)';
const String rumusTl = 'TL = (Tp + Tt + Tb) ÷ 3';
const String rumusFt =
    'HL < 10 cm: Ft = 4,184 × TL^(−0,4025). HL ≥ 10 cm: Ft = 14,785 × TL^(−0,7573). '
    'Ft tidak dihitung jika TL di luar 20–70 °C.';
const String rumusCa = 'Ca = 1,20 untuk kemarau, 0,90 untuk hujan';
const String rumusFkbBb = 'FKB-BB = 77,343 × beban^(−2,0715)';
const String rumusDb = 'dB = 2 × (d3 − d1) × Ft × Ca × FKB-BB';
const String rumusStatistik =
    'dR = Σ dB ÷ n. S = √(Σ(dB − dR)² ÷ (n − 1)). FK = S ÷ dR × 100%';
const String rumusDwakil = 'Dwakil = dR + k × S, dengan k = 2';

const String rumusR1 = 'R1 = [(1 + i)^(n − 1) − 1] ÷ i. Jika i = 0, R1 = n − 1';
const String rumusR2 = 'R2 = 1';
const String rumusLhrAkhir = 'LHR akhir = LHR awal × (1 + i)^(n − 1)';
const String rumusEsa1 = 'ESA1 = LHR awal × VDF faktual × 365 × R1 × DD × DL';
const String rumusEsa2 = 'ESA2 = LHR akhir × VDF normal × 365 × R2 × DD × DL';
const String rumusCesa = 'CESA = Σ(ESA1 + ESA2) seluruh kode';
const String rumusDrencana = 'Drencana = 22,208 × CESA^(−0,2307)';

const String rumusKeputusan =
    'O01 jika Dwakil ≤ Drencana. O02 jika Dwakil > Drencana.';
const String rumusHo =
    'Ho = [ln(1,0364) + ln(Dwakil) − ln(Drencana)] ÷ 0,0597 (hanya untuk O02)';

