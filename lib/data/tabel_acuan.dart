import 'dart:convert';

typedef PemuatAsset = Future<String> Function(String path);

const String _pathVdf = 'assets/acuan/vdf_tabel_3_4_v1.json';
const String _pathDl = 'assets/acuan/dl_tabel_4_2_v1.json';
const String _pathPertumbuhan = 'assets/acuan/pertumbuhan_v1.json';
const String _pathUmurRencana = 'assets/acuan/umur_rencana_v1.json';
const String _pathTabel6 = 'assets/acuan/tabel6_tt_tb_v1.json';

/// Jumlah kode kendaraan yang wajib ada.
const int jumlahKodeVdfWajib = 20;

/// Satu baris VDF
class BarisVdf {
  const BarisVdf({
    required this.kode,
    required this.nama,
    required this.kategori,
    required this.vdfFaktual,
    required this.vdfNormal,
  });

  final String kode;
  final String nama;
  final String kategori;
  final double vdfFaktual;
  final double vdfNormal;
}

/// Seluruh tabel acuan yang sudah diperiksa.
class TabelAcuan {
  const TabelAcuan({
    required this.versiVdf,
    required this.vdf,
    required this.dlPerLajur,
    required this.pertumbuhan,
    required this.umurRencana,
    required this.tabel6,
  });

  /// Versi file VDF. Dicatat di kolom versi_vdf setiap perhitungan.
  final String versiVdf;

  /// Daftar 20 kode kendaraan.
  final List<BarisVdf> vdf;

  /// Jumlah lajur per arah (1 sampai 4) ke nilai DL.
  final Map<int, double> dlPerLajur;

  /// Nama kategori ke nilai i sebagai pecahan.
  final Map<String, double> pertumbuhan;

  /// Kode jenis pekerjaan (pb, pn, pm) ke umur rencana dalam tahun.
  final Map<String, int> umurRencana;

  /// Baris [X = Tu+Tp, Tt 5 cm, Tb 10 cm].
  final List<List<double>> tabel6;

  /// Mencari baris VDF berdasarkan kode. Melempar error jika kode tidak ada.
  BarisVdf cariVdf(String kode) {
    for (final baris in vdf) {
      if (baris.kode == kode) return baris;
    }
    throw ArgumentError('Kode kendaraan $kode tidak ada di tabel VDF.');
  }

  /// Memuat dan memeriksa semua tabel acuan.
  static Future<TabelAcuan> muat(PemuatAsset pemuat) async {
    final vdfJson = await _bacaObjek(pemuat, _pathVdf);
    final dlJson = await _bacaObjek(pemuat, _pathDl);
    final pertumbuhanJson = await _bacaObjek(pemuat, _pathPertumbuhan);
    final umurJson = await _bacaObjek(pemuat, _pathUmurRencana);
    final tabel6Json = await _bacaObjek(pemuat, _pathTabel6);

    return TabelAcuan(
      versiVdf: _teks(vdfJson, 'versi', _pathVdf),
      vdf: _parseVdf(vdfJson),
      dlPerLajur: _parseDl(dlJson),
      pertumbuhan: _parsePertumbuhan(pertumbuhanJson),
      umurRencana: _parseUmurRencana(umurJson),
      tabel6: _parseTabel6(tabel6Json),
    );
  }
}

Future<Map<String, dynamic>> _bacaObjek(PemuatAsset pemuat, String path) async {
  final teks = await pemuat(path);
  final hasil = jsonDecode(teks);
  if (hasil is! Map<String, dynamic>) {
    throw FormatException('$path: akar file harus berupa objek JSON.');
  }
  return hasil;
}

List<dynamic> _daftar(Map<String, dynamic> json, String kunci, String path) {
  final nilai = json[kunci];
  if (nilai is! List<dynamic>) {
    throw FormatException('$path: field "$kunci" harus berupa daftar.');
  }
  return nilai;
}

Map<String, dynamic> _objek(Object? nilai, String konteks) {
  if (nilai is! Map<String, dynamic>) {
    throw FormatException('$konteks: harus berupa objek.');
  }
  return nilai;
}

String _teks(Map<String, dynamic> json, String kunci, String path) {
  final nilai = json[kunci];
  if (nilai is! String || nilai.trim().isEmpty) {
    throw FormatException('$path: field "$kunci" wajib berupa teks.');
  }
  return nilai;
}

double _angka(Map<String, dynamic> json, String kunci, String konteks) {
  final nilai = json[kunci];
  if (nilai is! num || !nilai.isFinite) {
    throw FormatException('$konteks: field "$kunci" harus berupa angka.');
  }
  return nilai.toDouble();
}

int _bilangatBulat(Map<String, dynamic> json, String kunci, String konteks) {
  final nilai = json[kunci];
  if (nilai is! int) {
    throw FormatException(
      '$konteks: field "$kunci" harus berupa bilangan bulat.',
    );
  }
  return nilai;
}

List<BarisVdf> _parseVdf(Map<String, dynamic> json) {
  final data = _daftar(json, 'data', _pathVdf);
  final hasil = <BarisVdf>[];
  final kodeSudahAda = <String>{};

  for (final item in data) {
    final baris = _objek(item, 'VDF');
    final kode = _teks(baris, 'kode', _pathVdf);
    final konteks = 'VDF kode $kode';

    if (!kodeSudahAda.add(kode)) {
      throw FormatException('$konteks: kode ganda.');
    }
    final vdfFaktual = _angka(baris, 'vdf_faktual', konteks);
    final vdfNormal = _angka(baris, 'vdf_normal', konteks);
    if (vdfFaktual < 0 || vdfNormal < 0) {
      throw FormatException('$konteks: VDF tidak boleh negatif.');
    }

    hasil.add(
      BarisVdf(
        kode: kode,
        nama: _teks(baris, 'nama', _pathVdf),
        kategori: _teks(baris, 'kategori', _pathVdf),
        vdfFaktual: vdfFaktual,
        vdfNormal: vdfNormal,
      ),
    );
  }

  if (hasil.length != jumlahKodeVdfWajib) {
    throw FormatException(
      '$_pathVdf: harus berisi $jumlahKodeVdfWajib kode, ditemukan ${hasil.length}.',
    );
  }
  return hasil;
}

Map<int, double> _parseDl(Map<String, dynamic> json) {
  final hasil = <int, double>{};
  for (final item in _daftar(json, 'data', _pathDl)) {
    final baris = _objek(item, 'DL');
    final lajur = _bilangatBulat(baris, 'jumlah_lajur', 'DL');
    final dl = _angka(baris, 'dl', 'DL lajur $lajur');
    if (lajur < 1 || lajur > 4) {
      throw FormatException('DL: jumlah lajur $lajur di luar 1 sampai 4.');
    }
    if (dl <= 0 || dl > 1) {
      throw FormatException('DL lajur $lajur harus di antara 0 dan 1.');
    }
    hasil[lajur] = dl;
  }
  if (hasil.length != 4) {
    throw FormatException('DL: harus berisi 4 baris (1 sampai 4 lajur).');
  }
  return hasil;
}

Map<String, double> _parsePertumbuhan(Map<String, dynamic> json) {
  final hasil = <String, double>{};
  for (final item in _daftar(json, 'data', _pathPertumbuhan)) {
    final baris = _objek(item, 'pertumbuhan');
    final kategori = _teks(baris, 'kategori', _pathPertumbuhan);
    final i = _angka(baris, 'i', 'pertumbuhan $kategori');
    if (i < 0 || i > 1) {
      throw FormatException(
        'Pertumbuhan $kategori: i harus pecahan, contoh 0.048.',
      );
    }
    hasil[kategori] = i;
  }
  if (hasil.length != 3) {
    throw FormatException('Pertumbuhan: harus berisi 3 kategori.');
  }
  return hasil;
}

Map<String, int> _parseUmurRencana(Map<String, dynamic> json) {
  final hasil = <String, int>{};
  for (final item in _daftar(json, 'data', _pathUmurRencana)) {
    final baris = _objek(item, 'umur rencana');
    final jenis = _teks(baris, 'jenis_pekerjaan', _pathUmurRencana);
    final umur = _bilangatBulat(baris, 'umur_rencana', 'umur $jenis');
    if (umur < 1) {
      throw FormatException('Umur rencana $jenis harus minimal 1 tahun.');
    }
    hasil[jenis] = umur;
  }
  for (final wajib in ['pb', 'pn', 'pm']) {
    if (!hasil.containsKey(wajib)) {
      throw FormatException('Umur rencana: jenis "$wajib" tidak ada.');
    }
  }
  return hasil;
}

List<List<double>> _parseTabel6(Map<String, dynamic> json) {
  final hasil = <List<double>>[];
  for (final item in _daftar(json, 'data', _pathTabel6)) {
    if (item is! List<dynamic> || item.length != 3) {
      throw FormatException('Tabel 6: setiap baris harus berisi 3 angka.');
    }
    final baris = item.map((n) {
      if (n is! num || !n.isFinite) {
        throw FormatException('Tabel 6: nilai harus berupa angka.');
      }
      return n.toDouble();
    }).toList();

    if (hasil.isNotEmpty && baris[0] <= hasil.last[0]) {
      throw FormatException('Tabel 6: nilai X harus naik urut tanpa duplikat.');
    }
    hasil.add(baris);
  }
  if (hasil.length < 2) {
    throw FormatException('Tabel 6: minimal 2 baris.');
  }
  return hasil;
}
