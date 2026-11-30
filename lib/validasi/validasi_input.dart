// Validasi input.

enum TingkatValidasi { tolak, peringatan }

/// Satu temuan validasi. Tolak menghentikan proses. Peringatan hanya ditampilkan.
class Temuan {
  const Temuan(this.tingkat, this.pesan);

  final TingkatValidasi tingkat;
  final String pesan;
}

/// Dilempar layanan jika ada temuan bertingkat tolak.
class ValidasiGagalException implements Exception {
  ValidasiGagalException(this.temuan);

  final List<Temuan> temuan;

  @override
  String toString() => temuan
      .where((t) => t.tingkat == TingkatValidasi.tolak)
      .map((t) => t.pesan)
      .join(' ');
}

/// True jika tidak ada temuan bertingkat tolak.
bool bisaDisimpan(List<Temuan> temuan) =>
    !temuan.any((t) => t.tingkat == TingkatValidasi.tolak);

const Set<String> kelasJalanValid = {'arteri', 'kolektor', 'lokal'};
const Set<String> musimValid = {'kemarau', 'hujan'};

final RegExp _formatTanggal = RegExp(r'^\d{4}-\d{2}-\d{2}$');
final RegExp _formatSta = RegExp(r'^\d+\+\d+$');

Temuan _tolak(String pesan) => Temuan(TingkatValidasi.tolak, pesan);
Temuan _peringatan(String pesan) => Temuan(TingkatValidasi.peringatan, pesan);

/// Validasi Data Ruas.
List<Temuan> validasiRuas({
  required String namaJalan,
  required String kelasJalan,
  required double hlCm,
  required double bebanTon,
  String? tanggalHl,
}) {
  final temuan = <Temuan>[];

  if (namaJalan.trim().isEmpty) {
    temuan.add(_tolak('Nama ruas wajib diisi.'));
  }
  if (!kelasJalanValid.contains(kelasJalan)) {
    temuan.add(_tolak('Pilih kelas jalan: Arteri, Kolektor, atau Lokal.'));
  }
  if (!hlCm.isFinite || hlCm <= 0) {
    temuan.add(_tolak('HL harus lebih dari 0 cm.'));
  } else if (hlCm < 1 || hlCm > 50) {
    temuan.add(
      _peringatan('HL di luar rentang usulan 1–50 cm. Tetap bisa lanjut.'),
    );
  }
  if (tanggalHl != null &&
      tanggalHl.isNotEmpty &&
      (!_formatTanggal.hasMatch(tanggalHl) ||
          DateTime.tryParse(tanggalHl) == null)) {
    temuan.add(_tolak('Tanggal data HL harus berformat YYYY-MM-DD.'));
  }
  if (!bebanTon.isFinite || bebanTon <= 0) {
    temuan.add(_tolak('Beban acuan harus lebih dari 0 ton.'));
  }
  return temuan;
}

/// Validasi satu titik STA Benkelman.
List<Temuan> validasiTitik({
  required String sta,
  required double d1Mm,
  required double d3Mm,
  required double tu,
  required double tp,
  required double bebanTon,
  required String musim,
}) {
  final temuan = <Temuan>[];

  if (!_formatSta.hasMatch(sta.trim())) {
    temuan.add(_tolak('STA harus berformat km+m, contoh 0+100.'));
  }
  if (!d1Mm.isFinite ||
      !d3Mm.isFinite ||
      !tu.isFinite ||
      !tp.isFinite ||
      !bebanTon.isFinite) {
    temuan.add(_tolak('Semua isian titik harus berupa angka.'));
    return temuan; // Hentikan di sini agar perbandingan di bawah tidak keliru.
  }
  if (d1Mm < 0) {
    temuan.add(_tolak('d1 tidak boleh negatif.'));
  }
  if (d3Mm < d1Mm) {
    temuan.add(_tolak('d3 harus lebih besar atau sama dengan d1.'));
  }
  final jumlahTuTp = tu + tp;
  if (jumlahTuTp < 45 || jumlahTuTp > 85) {
    temuan.add(_tolak('Kombinasi Tu dan Tp di luar tabel acuan (45–85 °C).'));
  }
  if (tu < 10 || tu > 45) {
    temuan.add(_peringatan('Tu di luar rentang usulan 10–45 °C.'));
  }
  if (tp < 20 || tp > 80) {
    temuan.add(_peringatan('Tp di luar rentang usulan 20–80 °C.'));
  }
  if (bebanTon <= 0) {
    temuan.add(_tolak('Beban aktual harus lebih dari 0 ton.'));
  }
  if (!musimValid.contains(musim)) {
    temuan.add(_tolak('Pilih musim: Kemarau atau Hujan.'));
  }
  return temuan;
}
