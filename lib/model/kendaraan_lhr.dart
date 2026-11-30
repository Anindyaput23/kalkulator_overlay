// Data satu kode kendaraan LHR. Nama field mengikuti tabel kendaraan_lhr.

double? _keDouble(Object? nilai) => (nilai as num?)?.toDouble();

class KendaraanLhr {
  KendaraanLhr({
    required this.perhitunganId,
    required this.kode,
    required this.lhrAwal,
    this.jenis,
    this.kategori,
    this.vdfFaktual,
    this.vdfNormal,
    this.lhrAkhir,
    this.esa1,
    this.esa2,
  });

  final String perhitunganId;

  /// Kode dari Tabel 3.4, contoh 5B atau 7C2A.
  final String kode;
  final String? jenis;
  final String? kategori;
  final double lhrAwal;
  final double? vdfFaktual;
  final double? vdfNormal;
  final double? lhrAkhir;
  final double? esa1;
  final double? esa2;

  Map<String, Object?> toMap() => {
    'perhitungan_id': perhitunganId,
    'kode': kode,
    'jenis': jenis,
    'kategori': kategori,
    'lhr_awal': lhrAwal,
    'vdf_faktual': vdfFaktual,
    'vdf_normal': vdfNormal,
    'lhr_akhir': lhrAkhir,
    'esa1': esa1,
    'esa2': esa2,
  };

  factory KendaraanLhr.fromMap(Map<String, Object?> m) => KendaraanLhr(
    perhitunganId: m['perhitungan_id'] as String,
    kode: m['kode'] as String,
    jenis: m['jenis'] as String?,
    kategori: m['kategori'] as String?,
    lhrAwal: _keDouble(m['lhr_awal'])!,
    vdfFaktual: _keDouble(m['vdf_faktual']),
    vdfNormal: _keDouble(m['vdf_normal']),
    lhrAkhir: _keDouble(m['lhr_akhir']),
    esa1: _keDouble(m['esa1']),
    esa2: _keDouble(m['esa2']),
  );
}
