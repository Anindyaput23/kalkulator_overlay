import 'package:uuid/uuid.dart';

import '../data/perhitungan_dao.dart';
import '../data/tabel_acuan.dart';
import '../konfigurasi/konfigurasi.dart';
import '../model/kendaraan_lhr.dart';
import '../model/perhitungan.dart';
import '../model/titik_bb.dart';
import '../rumus/benkelman.dart';
import '../rumus/lhr.dart';
import '../rumus/overlay.dart';
import '../validasi/validasi_input.dart';

/// Status titik yang belum dihitung ulang setelah Data Ruas berubah.
const String statusTitikBelumDihitung = 'belum_dihitung';

/// Data isian Data Ruas dari layar.
class DataRuas {
  const DataRuas({
    required this.namaJalan,
    required this.kelasJalan,
    required this.hlCm,
    this.id,
    this.tanggalHl,
    this.bebanTon,
  });

  /// null untuk dokumen baru. Berisi id untuk edit.
  final String? id;
  final String namaJalan;
  final String kelasJalan;
  final double hlCm;

  /// Format YYYY-MM-DD jika diisi.
  final String? tanggalHl;

  /// Beban acuan dari layar.
  final double? bebanTon;
}

/// Isian satu titik STA dari layar.
class InputTitik {
  const InputTitik({
    required this.sta,
    required this.d1Mm,
    required this.d3Mm,
    required this.tu,
    required this.tp,
    required this.bebanTon,
    required this.musim,
  });

  final String sta;
  final double d1Mm;
  final double d3Mm;
  final double tu;
  final double tp;
  final double bebanTon;
  final String musim;
}

/// Hasil gerbang Benkelman. Jika [lolos] false, perhitungan berhenti di sini.
class HasilBenkelman {
  const HasilBenkelman({
    required this.jumlahValid,
    required this.lolos,
    required this.alasanGagal,
    this.dR,
    this.s,
    this.fk,
    this.statusFk,
    this.dwakil,
  });

  final int jumlahValid;
  final bool lolos;

  /// Kosong jika lolos.
  final List<String> alasanGagal;
  final double? dR;
  final double? s;
  final double? fk;
  final String? statusFk;

  /// Hanya terisi jika lolos.
  final double? dwakil;
}

/// Isian LHR dan umur rencana dari layar.
class InputLhr {
  const InputLhr({
    required this.tahunSurvei,
    required this.lhrAwal,
    required this.jenisPekerjaan,
    required this.kategoriPertumbuhan,
    required this.jumlahLajurPerArah,
    this.dd = 0.5,
    this.dlSurvei,
  });

  final int tahunSurvei;

  /// Kode kendaraan ke LHR awal. Kode yang tidak diisi dianggap 0.
  final Map<String, int> lhrAwal;

  /// pb, pn, atau pm.
  final String jenisPekerjaan;

  /// Nama kategori persis seperti di pertumbuhan_v1.json.
  final String kategoriPertumbuhan;

  /// Jumlah lajur per arah, 1 sampai 4.
  final int jumlahLajurPerArah;

  // penerapan DD dan DL di rumus ESA.
  final double dd;

  /// Null memakai Tabel 4.2.
  final double? dlSurvei;
}

/// Hasil tahap LHR yang ditampilkan ke layar.
class HasilLhr {
  const HasilLhr({
    required this.totalLhr,
    required this.r1,
    required this.cesa,
    required this.drencana,
    required this.dl,
    required this.sumberDl,
  });

  final int totalLhr;
  final double r1;
  final double cesa;
  final double drencana;
  final double dl;
  final String sumberDl;
}

/// Hasil tahap overlay yang ditampilkan ke layar.
class HasilOverlay {
  const HasilOverlay({
    required this.keputusan,
    required this.dwakil,
    required this.drencana,
    required this.ho,
  });

  /// 'O01' atau 'O02'.
  final String keputusan;
  final double dwakil;
  final double drencana;

  /// Hanya terisi untuk O02.
  final double? ho;
}

class PerhitunganLayanan {
  PerhitunganLayanan({required this.dao, required this.acuan, Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  final PerhitunganDao dao;
  final TabelAcuan acuan;
  final Uuid _uuid;

  /// Menyimpan Data Ruas sebagai dokumen baru, atau sebagai edit jika [DataRuas.id] terisi.
  ///
  /// Saat edit, hasil Benkelman dan LHR dibuang karena input hulu berubah.
  /// Input titik dan kendaraan (LHR awal, VDF) tetap dipertahankan.
  Future<String> simpanDataRuas(
    DataRuas ruas, {
    required DateTime waktu,
  }) async {
    final temuan = validasiRuas(
      namaJalan: ruas.namaJalan,
      kelasJalan: ruas.kelasJalan,
      hlCm: ruas.hlCm,
      tanggalHl: ruas.tanggalHl,
      bebanTon: ruas.bebanTon ?? bebanAcuanTon,
    );
    if (!bisaDisimpan(temuan)) throw ValidasiGagalException(temuan);

    final idLama = ruas.id;
    final lama = idLama == null ? null : await dao.ambilDetail(idLama);
    if (idLama != null && lama == null) {
      throw StateError('Perhitungan tidak ditemukan.');
    }

    final id = idLama ?? _uuid.v4();
    final sekarang = waktu.toIso8601String();

    final induk = Perhitungan(
      id: id,
      createdAt: lama?.perhitungan.createdAt ?? sekarang,
      updatedAt: sekarang,
      statusTahap: 'data_ruas',
      namaJalan: ruas.namaJalan.trim(),
      kelasJalan: ruas.kelasJalan,
      hlCm: ruas.hlCm,
      tanggalHl: ruas.tanggalHl,
      bebanAcuanTon: ruas.bebanTon ?? bebanAcuanTon,
      k: kDwakil,
      versiAturan: versiAturan,
    );

    await dao.simpan(
      PerhitunganLengkap(
        perhitungan: induk,
        titik: (lama?.titik ?? const <TitikBenkelman>[])
            .map(_tanpaHasilTitik)
            .toList(),
        kendaraan: (lama?.kendaraan ?? const <KendaraanLhr>[])
            .map(_tanpaHasilKendaraan)
            .toList(),
      ),
    );
    return id;
  }

  /// Memvalidasi semua titik, menghitung Benkelman, lalu menyimpan hasilnya.
  ///
  /// Jika ada titik yang ditolak, tidak ada yang disimpan dan error dilempar.
  /// Jika titik valid kurang dari 2 atau FK di atas 30%, data tetap disimpan
  /// sebagai tahap benkelman, tetapi [HasilBenkelman.lolos] bernilai false.
  Future<HasilBenkelman> hitungDanSimpanBenkelman(
    String id,
    List<InputTitik> input, {
    required DateTime waktu,
  }) async {
    final lengkap = await dao.ambilDetail(id);
    if (lengkap == null) throw StateError('Perhitungan tidak ditemukan.');
    final induk = lengkap.perhitungan;
    final hl = induk.hlCm;
    if (hl == null) throw StateError('HL belum diisi di Data Ruas.');

    // Validasi semua titik. Temuan diberi awalan STA agar jelas titik mana.
    final semuaTemuan = <Temuan>[];
    for (final t in input) {
      final temuanTitik = validasiTitik(
        sta: t.sta,
        d1Mm: t.d1Mm,
        d3Mm: t.d3Mm,
        tu: t.tu,
        tp: t.tp,
        bebanTon: t.bebanTon,
        musim: t.musim,
      );
      for (final x in temuanTitik) {
        semuaTemuan.add(Temuan(x.tingkat, 'STA ${t.sta}: ${x.pesan}'));
      }
    }
    if (!bisaDisimpan(semuaTemuan)) throw ValidasiGagalException(semuaTemuan);

    final titikHasil = <TitikBenkelman>[];
    final dbValid = <double>[];
    for (var i = 0; i < input.length; i++) {
      final t = input[i];
      final r = hitungTitik(
        tu: t.tu,
        tp: t.tp,
        hlCm: hl,
        d1Mm: t.d1Mm,
        d3Mm: t.d3Mm,
        bebanTon: t.bebanTon,
        musim: t.musim,
        tabel6: acuan.tabel6,
        caKemarau: caKemarau,
        caHujan: caHujan,
      );
      if (r.diteruskan && r.db != null) {
        dbValid.add(r.db!);
      }
      final ca = hitungCa(t.musim, caKemarau: caKemarau, caHujan: caHujan);

      titikHasil.add(
        TitikBenkelman(
          id: _uuid.v4(),
          perhitunganId: id,
          urut: i + 1,
          sta: t.sta.trim(),
          d1Mm: t.d1Mm,
          d3Mm: t.d3Mm,
          tuC: t.tu,
          tpC: t.tp,
          bebanTon: t.bebanTon,
          musim: t.musim,
          statusTitik: r.diteruskan ? 'valid' : 'tidak_diteruskan',
          ca: ca,
          ttC: r.tt,
          tbC: r.tb,
          tlC: r.tl,
          ft: r.ft,
          fkbBb: r.fkbBb,
          dbMm: r.db,
        ),
      );
    }

    // Statistik dan gerbang FK.
    final alasan = <String>[];
    double? dR;
    double? s;
    double? fk;
    String? statusFkTeks;
    double? dwakil;

    if (dbValid.length < 2) {
      alasan.add('Jumlah titik valid minimal 2.');
    } else {
      try {
        final segmen = hitungSegmen(dbValid);
        dR = segmen.dR;
        s = segmen.s;
        fk = segmen.fk;
        statusFkTeks = statusFk(segmen.fk);
        if (!benkelmanLolos(segmen.fk)) {
          alasan.add('FK di atas 30%: tidak diizinkan.');
        }
        dwakil = hitungDwakil(segmen.dR, segmen.s, kDwakil);
      } on ArgumentError catch (e) {
        alasan.add('${e.message}');
      }
    }

    final lolos = alasan.isEmpty;

    // Hasil LHR dan overlay dibuang karena Benkelman berubah.
    final sekarang = waktu.toIso8601String();
    final indukBaru = Perhitungan(
      id: induk.id,
      createdAt: induk.createdAt,
      updatedAt: sekarang,
      statusTahap: 'benkelman',
      namaJalan: induk.namaJalan,
      kelasJalan: induk.kelasJalan,
      hlCm: induk.hlCm,
      tanggalHl: induk.tanggalHl,
      bebanAcuanTon: induk.bebanAcuanTon,
      k: kDwakil,
      drMm: dR,
      sMm: s,
      fkPercent: fk,
      statusFk: statusFkTeks,
      dwakilMm: lolos ? dwakil : null,
      versiAturan: versiAturan,
    );

    await dao.simpan(
      PerhitunganLengkap(
        perhitungan: indukBaru,
        titik: titikHasil,
        kendaraan: lengkap.kendaraan.map(_tanpaHasilKendaraan).toList(),
      ),
    );

    return HasilBenkelman(
      jumlahValid: dbValid.length,
      lolos: lolos,
      alasanGagal: alasan,
      dR: dR,
      s: s,
      fk: fk,
      statusFk: statusFkTeks,
      dwakil: lolos ? dwakil : null,
    );
  }

  /// Menyimpan parameter LHR, menghitung ESA per kode, CESA, dan Drencana.
  ///
  /// Hanya bisa dijalankan setelah Benkelman lolos.
  /// Semua 20 kode VDF disimpan, termasuk yang LHR-nya 0 (TC-08).
  Future<HasilLhr> simpanLhr(
    String id,
    InputLhr input, {
    required DateTime waktu,
  }) async {
    final lengkap = await dao.ambilDetail(id);
    if (lengkap == null) throw StateError('Perhitungan tidak ditemukan.');
    final induk = lengkap.perhitungan;
    if (induk.dwakilMm == null) {
      throw StateError('Benkelman belum lolos. LHR tidak dapat dihitung.');
    }

    final temuan = _validasiLhr(input);
    if (!bisaDisimpan(temuan)) throw ValidasiGagalException(temuan);

    final umur = acuan.umurRencana[input.jenisPekerjaan]!;
    final i = acuan.pertumbuhan[input.kategoriPertumbuhan]!;
    final dlAcuan = acuan.dlPerLajur[input.jumlahLajurPerArah]!;
    final dl = input.dlSurvei ?? dlAcuan;
    final sumberDl = input.dlSurvei == null
        ? 'Tabel 4.2 Panduan v1.2'
        : 'Survei setempat';

    // ESA per kode. Semua 20 kode diproses, kode tanpa LHR diisi 0.
    final kendaraan = <KendaraanLhr>[];
    final semuaEsa = <double>[];
    var totalLhr = 0;

    for (final v in acuan.vdf) {
      final lhrAwal = input.lhrAwal[v.kode] ?? 0;
      totalLhr += lhrAwal;
      final hasil = hitungEsaSatuKode(
        lhrAwal: lhrAwal.toDouble(),
        vdfFaktual: v.vdfFaktual,
        vdfNormal: v.vdfNormal,
        i: i,
        umurRencana: umur,
        dd: input.dd,
        dl: dl,
        hariPerTahun: hariPerTahun,
      );
      semuaEsa.add(hasil.esa1);
      semuaEsa.add(hasil.esa2);

      kendaraan.add(
        KendaraanLhr(
          perhitunganId: id,
          kode: v.kode,
          jenis: v.nama,
          kategori: v.kategori,
          lhrAwal: lhrAwal.toDouble(),
          vdfFaktual: v.vdfFaktual,
          vdfNormal: v.vdfNormal,
          lhrAkhir: hasil.lhrAkhir,
          esa1: hasil.esa1,
          esa2: hasil.esa2,
        ),
      );
    }

    final cesa = hitungCesa(semuaEsa);
    final drencana = hitungDrencana(cesa);
    final r1Nilai = hitungR1(i, umur);

    // Hasil overlay lama ikut dibuang karena Drencana berubah.
    final sekarang = waktu.toIso8601String();
    final dasar = _dasarBenkelman(
      induk,
      statusTahap: 'lhr',
      updatedAt: sekarang,
    );
    final indukLhr = dasar.copyWith(
      tahunSurvei: input.tahunSurvei,
      jenisPekerjaan: input.jenisPekerjaan,
      umurRencana: umur,
      kategoriPertumbuhan: input.kategoriPertumbuhan,
      i: i,
      jumlahLajurPerArah: input.jumlahLajurPerArah,
      dd: input.dd,
      dl: dl,
      sumberParameter: 'DL: $sumberDl',
      r1: r1Nilai,
      r2: r2,
      cesa: cesa,
      drencanaMm: drencana,
      metodeCesa: 'praktik_excel_ta_belum_disahkan',
      versiVdf: acuan.versiVdf,
    );

    await dao.simpan(
      PerhitunganLengkap(
        perhitungan: indukLhr,
        titik: lengkap.titik,
        kendaraan: kendaraan,
      ),
    );

    return HasilLhr(
      totalLhr: totalLhr,
      r1: r1Nilai,
      cesa: cesa,
      drencana: drencana,
      dl: dl,
      sumberDl: sumberDl,
    );
  }

  /// Menentukan O01 atau O02 dan menghitung Ho untuk O02 tanpa menyimpan.
  Future<HasilOverlay> hitungOverlay(String id) async {
    final lengkap = await dao.ambilDetail(id);
    if (lengkap == null) throw StateError('Perhitungan tidak ditemukan.');
    final induk = lengkap.perhitungan;

    final dwakil = induk.dwakilMm;
    final drencana = induk.drencanaMm;
    if (induk.statusTahap != 'lhr' || dwakil == null || drencana == null) {
      throw StateError('LHR belum dihitung. Overlay tidak dapat dihitung.');
    }

    final keputusan = keputusanOverlay(dwakil, drencana);
    final ho = hitungHo(dwakil, drencana);

    return HasilOverlay(
      keputusan: keputusan,
      dwakil: dwakil,
      drencana: drencana,
      ho: ho,
    );
  }

  /// Menyimpan hasil overlay setelah pengguna meninjau pratinjau.
  Future<void> simpanOverlay(String id, {required DateTime waktu}) async {
    final lengkap = await dao.ambilDetail(id);
    if (lengkap == null) throw StateError('Perhitungan tidak ditemukan.');
    final induk = lengkap.perhitungan;

    final hasil = await hitungOverlay(id);

    final indukSelesai = induk.copyWith(
      statusTahap: 'selesai',
      updatedAt: waktu.toIso8601String(),
      perbandingan: hasil.dwakil > hasil.drencana
          ? 'dwakil_gt_drencana'
          : 'dwakil_le_drencana',
      keputusan: hasil.keputusan,
      hoCm: hasil.ho,
    );

    await dao.simpan(
      PerhitunganLengkap(
        perhitungan: indukSelesai,
        titik: lengkap.titik,
        kendaraan: lengkap.kendaraan,
      ),
    );
  }

  /// Validasi isian LHR. Aturan mengikuti PRD bagian 9.1 dan 11.
  /// TODO: pindahkan ke validasi_input.dart agar satu tempat untuk semua aturan.
  List<Temuan> _validasiLhr(InputLhr input) {
    final temuan = <Temuan>[];
    Temuan tolak(String pesan) => Temuan(TingkatValidasi.tolak, pesan);

    final kodeValid = acuan.vdf.map((v) => v.kode).toSet();

    if (input.tahunSurvei < 1990 || input.tahunSurvei > 2100) {
      temuan.add(tolak('Tahun survei tidak valid.'));
    }
    if (!acuan.umurRencana.containsKey(input.jenisPekerjaan)) {
      temuan.add(tolak('Pilih jenis pekerjaan: pb, pn, atau pm.'));
    }
    if (!acuan.pertumbuhan.containsKey(input.kategoriPertumbuhan)) {
      temuan.add(tolak('Pilih kategori pertumbuhan yang tersedia.'));
    }
    if (!acuan.dlPerLajur.containsKey(input.jumlahLajurPerArah)) {
      temuan.add(tolak('Jumlah lajur per arah harus 1 sampai 4.'));
    }
    if (!input.dd.isFinite || input.dd <= 0 || input.dd > 1) {
      temuan.add(tolak('DD harus di antara 0 dan 1.'));
    }
    final dlSurvei = input.dlSurvei;
    if (dlSurvei != null &&
        (!dlSurvei.isFinite || dlSurvei <= 0 || dlSurvei > 1)) {
      temuan.add(tolak('DL survei harus di antara 0 dan 1.'));
    }
    for (final e in input.lhrAwal.entries) {
      if (!kodeValid.contains(e.key)) {
        temuan.add(tolak('Kode kendaraan ${e.key} tidak dikenal.'));
      }
      if (e.value < 0) {
        temuan.add(tolak('LHR kode ${e.key} tidak boleh negatif.'));
      }
    }
    if (input.lhrAwal.values.every((n) => n == 0)) {
      temuan.add(tolak('Total LHR nol. Isi minimal satu kode kendaraan.'));
    }
    return temuan;
  }

  /// Induk tanpa hasil LHR dan overlay. Dipakai untuk membuang hasil lama.
  Perhitungan _dasarBenkelman(
    Perhitungan p, {
    required String statusTahap,
    required String updatedAt,
  }) => Perhitungan(
    id: p.id,
    createdAt: p.createdAt,
    updatedAt: updatedAt,
    statusTahap: statusTahap,
    namaJalan: p.namaJalan,
    kelasJalan: p.kelasJalan,
    hlCm: p.hlCm,
    tanggalHl: p.tanggalHl,
    bebanAcuanTon: p.bebanAcuanTon,
    drMm: p.drMm,
    sMm: p.sMm,
    fkPercent: p.fkPercent,
    statusFk: p.statusFk,
    k: p.k,
    dwakilMm: p.dwakilMm,
    versiAturan: p.versiAturan,
  );

  /// Titik tanpa hasil hitung. Input tetap ada, status jadi belum dihitung.
  TitikBenkelman _tanpaHasilTitik(TitikBenkelman t) => TitikBenkelman(
    id: t.id,
    perhitunganId: t.perhitunganId,
    urut: t.urut,
    sta: t.sta,
    d1Mm: t.d1Mm,
    d3Mm: t.d3Mm,
    tuC: t.tuC,
    tpC: t.tpC,
    bebanTon: t.bebanTon,
    musim: t.musim,
    statusTitik: statusTitikBelumDihitung,
  );

  /// Kendaraan tanpa hasil ESA dan LHR akhir. LHR awal dan VDF tetap.
  KendaraanLhr _tanpaHasilKendaraan(KendaraanLhr k) => KendaraanLhr(
    perhitunganId: k.perhitunganId,
    kode: k.kode,
    jenis: k.jenis,
    kategori: k.kategori,
    lhrAwal: k.lhrAwal,
    vdfFaktual: k.vdfFaktual,
    vdfNormal: k.vdfNormal,
  );
}
