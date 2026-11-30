// Konfigurasi aplikasi Kalkulator Overlay Jalan.
// Nilai di sini bisa berubah tanpa mengubah rumus.

/// Beban acuan standar (ton). Nilai awal dari PRD bagian 6.
const double bebanAcuanTon = 8.16;

/// Kedalaman Tt dan Tb (cm) untuk pembacaan Tabel 6.
// TODO [PERLU KONFIRMASI] PRD 13.7: kedalaman Tt dan Tb untuk tiap jenis lapisan.
const int kedalamanTtCm = 5;
const int kedalamanTbCm = 10;

/// Faktor musim Ca untuk FKB-BB.
const double caKemarau = 1.20;
const double caHujan = 0.90;

/// Konstanta k pada Dwakil = dR + k x S. Tetap 2 untuk semua kelas jalan.
// TODO [PERLU KONFIRMASI] PRD 13.5: apakah k tetap 2 untuk semua kelas.
const double kDwakil = 2.0;

/// Jumlah hari per tahun untuk perhitungan ESA.
const double hariPerTahun = 365;

/// Versi aturan yang dicatat di setiap baris hasil, agar hasil lama bisa ditelusuri.
const String versiAturan = 'panduan-v1.2';