// Data satu titik STA Benkelman. Nama field mengikuti tabel titik_benkelman.

double? _keDouble(Object? nilai) => (nilai as num?)?.toDouble();

class TitikBenkelman {
  TitikBenkelman({
    required this.id,
    required this.perhitunganId,
    required this.urut,
    required this.sta,
    required this.d1Mm,
    required this.d3Mm,
    required this.tuC,
    required this.tpC,
    required this.bebanTon,
    required this.musim,
    required this.statusTitik,
    this.ca,
    this.ttC,
    this.tbC,
    this.tlC,
    this.ft,
    this.fkbBb,
    this.dbMm,
  });

  final String id;
  final String perhitunganId;
  final int urut;

  /// Format km+m, contoh 0+100.
  final String sta;
  final double d1Mm;
  final double d3Mm;
  final double tuC;
  final double tpC;
  final double bebanTon;

  /// kemarau atau hujan.
  final String musim;

  /// valid, ditolak, atau tidak_diteruskan.
  final String statusTitik;
  final double? ca;
  final double? ttC;
  final double? tbC;
  final double? tlC;
  final double? ft;
  final double? fkbBb;
  final double? dbMm;

  Map<String, Object?> toMap() => {
    'id': id,
    'perhitungan_id': perhitunganId,
    'urut': urut,
    'sta': sta,
    'd1_mm': d1Mm,
    'd3_mm': d3Mm,
    'tu_c': tuC,
    'tp_c': tpC,
    'beban_ton': bebanTon,
    'musim': musim,
    'ca': ca,
    'tt_c': ttC,
    'tb_c': tbC,
    'tl_c': tlC,
    'ft': ft,
    'fkb_bb': fkbBb,
    'db_mm': dbMm,
    'status_titik': statusTitik,
  };

  factory TitikBenkelman.fromMap(Map<String, Object?> m) => TitikBenkelman(
    id: m['id'] as String,
    perhitunganId: m['perhitungan_id'] as String,
    urut: (m['urut'] as num).toInt(),
    sta: m['sta'] as String,
    d1Mm: _keDouble(m['d1_mm'])!,
    d3Mm: _keDouble(m['d3_mm'])!,
    tuC: _keDouble(m['tu_c'])!,
    tpC: _keDouble(m['tp_c'])!,
    bebanTon: _keDouble(m['beban_ton'])!,
    musim: m['musim'] as String,
    statusTitik: m['status_titik'] as String,
    ca: _keDouble(m['ca']),
    ttC: _keDouble(m['tt_c']),
    tbC: _keDouble(m['tb_c']),
    tlC: _keDouble(m['tl_c']),
    ft: _keDouble(m['ft']),
    fkbBb: _keDouble(m['fkb_bb']),
    dbMm: _keDouble(m['db_mm']),
  );
}
