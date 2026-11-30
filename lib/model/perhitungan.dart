// Data satu dokumen perhitungan. Murni Dart. Nama field mengikuti tabel

double? _keDouble(Object? nilai) => (nilai as num?)?.toDouble();
int? _keInt(Object? nilai) => (nilai as num?)?.toInt();

class Perhitungan {
  Perhitungan({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.statusTahap,
    required this.namaJalan,
    required this.kelasJalan,
    required this.bebanAcuanTon,
    required this.versiAturan,
    this.k = 2,
    this.hlCm,
    this.tanggalHl,
    this.drMm,
    this.sMm,
    this.fkPercent,
    this.statusFk,
    this.dwakilMm,
    this.tahunSurvei,
    this.jenisPekerjaan,
    this.umurRencana,
    this.kategoriPertumbuhan,
    this.i,
    this.jumlahLajurPerArah,
    this.dd,
    this.dl,
    this.sumberParameter,
    this.r1,
    this.r2,
    this.cesa,
    this.drencanaMm,
    this.metodeCesa,
    this.versiVdf,
    this.perbandingan,
    this.keputusan,
    this.hoCm,
  });

  final String id;
  final String createdAt;
  final String updatedAt;

  /// data_ruas, benkelman, lhr, atau selesai.
  final String statusTahap;
  final String namaJalan;

  /// arteri, kolektor, atau lokal.
  final String kelasJalan;
  final double? hlCm;

  /// Format YYYY-MM-DD.
  final String? tanggalHl;
  final double bebanAcuanTon;

  // Statistik Benkelman
  final double? drMm;
  final double? sMm;
  final double? fkPercent;
  final String? statusFk;

  /// Konstanta k untuk Dwakil. Default 2.
  final double k;
  final double? dwakilMm;

  // Parameter LHR
  final int? tahunSurvei;

  /// pb, pn, atau pm.
  final String? jenisPekerjaan;
  final int? umurRencana;
  final String? kategoriPertumbuhan;
  final double? i;
  final int? jumlahLajurPerArah;
  final double? dd;
  final double? dl;
  final String? sumberParameter;

  // Hasil LHR
  final double? r1;
  final double? r2;
  final double? cesa;
  final double? drencanaMm;
  final String? metodeCesa;
  final String? versiVdf;

  // Hasil overlay
  final String? perbandingan;
  final String? keputusan;
  final double? hoCm;
  final String versiAturan;

  /// Salinan dengan sebagian field diganti. Field yang tidak diisi tetap.
  Perhitungan copyWith({
    String? statusTahap,
    String? updatedAt,
    int? tahunSurvei,
    String? jenisPekerjaan,
    int? umurRencana,
    String? kategoriPertumbuhan,
    double? i,
    int? jumlahLajurPerArah,
    double? dd,
    double? dl,
    String? sumberParameter,
    double? r1,
    double? r2,
    double? cesa,
    double? drencanaMm,
    String? metodeCesa,
    String? versiVdf,
    String? perbandingan,
    String? keputusan,
    double? hoCm,
  }) => Perhitungan(
    id: id,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    statusTahap: statusTahap ?? this.statusTahap,
    namaJalan: namaJalan,
    kelasJalan: kelasJalan,
    hlCm: hlCm,
    tanggalHl: tanggalHl,
    bebanAcuanTon: bebanAcuanTon,
    drMm: drMm,
    sMm: sMm,
    fkPercent: fkPercent,
    statusFk: statusFk,
    k: k,
    dwakilMm: dwakilMm,
    tahunSurvei: tahunSurvei ?? this.tahunSurvei,
    jenisPekerjaan: jenisPekerjaan ?? this.jenisPekerjaan,
    umurRencana: umurRencana ?? this.umurRencana,
    kategoriPertumbuhan: kategoriPertumbuhan ?? this.kategoriPertumbuhan,
    i: i ?? this.i,
    jumlahLajurPerArah: jumlahLajurPerArah ?? this.jumlahLajurPerArah,
    dd: dd ?? this.dd,
    dl: dl ?? this.dl,
    sumberParameter: sumberParameter ?? this.sumberParameter,
    r1: r1 ?? this.r1,
    r2: r2 ?? this.r2,
    cesa: cesa ?? this.cesa,
    drencanaMm: drencanaMm ?? this.drencanaMm,
    metodeCesa: metodeCesa ?? this.metodeCesa,
    versiVdf: versiVdf ?? this.versiVdf,
    perbandingan: perbandingan ?? this.perbandingan,
    keputusan: keputusan ?? this.keputusan,
    hoCm: hoCm ?? this.hoCm,
    versiAturan: versiAturan,
  );

  Map<String, Object?> toMap() => {
    'id': id,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'status_tahap': statusTahap,
    'nama_jalan': namaJalan,
    'kelas_jalan': kelasJalan,
    'hl_cm': hlCm,
    'tanggal_hl': tanggalHl,
    'beban_acuan_ton': bebanAcuanTon,
    'dr_mm': drMm,
    's_mm': sMm,
    'fk_percent': fkPercent,
    'status_fk': statusFk,
    'k': k,
    'dwakil_mm': dwakilMm,
    'tahun_survei': tahunSurvei,
    'jenis_pekerjaan': jenisPekerjaan,
    'umur_rencana': umurRencana,
    'kategori_pertumbuhan': kategoriPertumbuhan,
    'i': i,
    'jumlah_lajur_per_arah': jumlahLajurPerArah,
    'dd': dd,
    'dl': dl,
    'sumber_parameter': sumberParameter,
    'r1': r1,
    'r2': r2,
    'cesa': cesa,
    'drencana_mm': drencanaMm,
    'metode_cesa': metodeCesa,
    'versi_vdf': versiVdf,
    'perbandingan': perbandingan,
    'keputusan': keputusan,
    'ho_cm': hoCm,
    'versi_aturan': versiAturan,
  };

  factory Perhitungan.fromMap(Map<String, Object?> m) => Perhitungan(
    id: m['id'] as String,
    createdAt: m['created_at'] as String,
    updatedAt: m['updated_at'] as String,
    statusTahap: m['status_tahap'] as String,
    namaJalan: m['nama_jalan'] as String,
    kelasJalan: m['kelas_jalan'] as String,
    hlCm: _keDouble(m['hl_cm']),
    tanggalHl: m['tanggal_hl'] as String?,
    bebanAcuanTon: _keDouble(m['beban_acuan_ton'])!,
    drMm: _keDouble(m['dr_mm']),
    sMm: _keDouble(m['s_mm']),
    fkPercent: _keDouble(m['fk_percent']),
    statusFk: m['status_fk'] as String?,
    k: _keDouble(m['k']) ?? 2,
    dwakilMm: _keDouble(m['dwakil_mm']),
    tahunSurvei: _keInt(m['tahun_survei']),
    jenisPekerjaan: m['jenis_pekerjaan'] as String?,
    umurRencana: _keInt(m['umur_rencana']),
    kategoriPertumbuhan: m['kategori_pertumbuhan'] as String?,
    i: _keDouble(m['i']),
    jumlahLajurPerArah: _keInt(m['jumlah_lajur_per_arah']),
    dd: _keDouble(m['dd']),
    dl: _keDouble(m['dl']),
    sumberParameter: m['sumber_parameter'] as String?,
    r1: _keDouble(m['r1']),
    r2: _keDouble(m['r2']),
    cesa: _keDouble(m['cesa']),
    drencanaMm: _keDouble(m['drencana_mm']),
    metodeCesa: m['metode_cesa'] as String?,
    versiVdf: m['versi_vdf'] as String?,
    perbandingan: m['perbandingan'] as String?,
    keputusan: m['keputusan'] as String?,
    hoCm: _keDouble(m['ho_cm']),
    versiAturan: m['versi_aturan'] as String,
  );
}
