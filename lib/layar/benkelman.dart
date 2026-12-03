
import 'dart:async';

import 'package:flutter/material.dart';

import '../data/perhitungan_dao.dart';
import '../layanan/perhitungan.dart';
import '../tampilan/benkelman.dart';
import '../validasi/validasi_input.dart';
import 'hasil_benkelman.dart';
import 'lhr.dart';

class BenkelmanLayar extends StatefulWidget {
  const BenkelmanLayar({
    super.key,
    required this.layanan,
    required this.dao,
    required this.idPerhitungan,
  });

  final PerhitunganLayanan layanan;
  final PerhitunganDao dao;
  final String idPerhitungan;

  @override
  State<BenkelmanLayar> createState() => _BenkelmanLayarState();
}

class _FormTitik {
  _FormTitik({
    String sta = '',
    String d1 = '',
    String d3 = '',
    String tu = '',
    String tp = '',
    this.musim = 'kemarau',
  }) : staCtrl = TextEditingController(text: sta),
       d1Ctrl = TextEditingController(text: d1),
       d3Ctrl = TextEditingController(text: d3),
       tuCtrl = TextEditingController(text: tu),
       tpCtrl = TextEditingController(text: tp);

  final TextEditingController staCtrl;
  final TextEditingController d1Ctrl;
  final TextEditingController d3Ctrl;
  final TextEditingController tuCtrl;
  final TextEditingController tpCtrl;

  String musim;

  List<TextEditingController> get _semua => [
    staCtrl,
    d1Ctrl,
    d3Ctrl,
    tuCtrl,
    tpCtrl,
  ];

  bool get kosong => _semua.every((c) => c.text.trim().isEmpty);

  bool get lengkap => _semua.every((c) => c.text.trim().isNotEmpty);

  void dispose() {
    for (final c in _semua) {
      c.dispose();
    }
  }
}

class _BenkelmanLayarState extends State<BenkelmanLayar> {
  final List<_FormTitik> _titik = [];

  String _namaJalan = '';
  String _hlTeks = '-';
  String _tanggalTeks = '-';

  double? _beban;
  double? _dwakilMm;
  double? _drMm;

  int _jumlahTitikValid = 0;

  bool _memuat = true;
  bool _sedangHitung = false;
  bool _hasilTersedia = false;

  // Pengelolaan notifikasi floating di bagian atas.
  OverlayEntry? _notifikasiEntry;
  Timer? _notifikasiTimer;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  @override
  void dispose() {
    _notifikasiTimer?.cancel();
    _notifikasiEntry?.remove();
    _notifikasiEntry = null;

    for (final f in _titik) {
      f.dispose();
    }

    super.dispose();
  }

  String _formatTanggal(String nilai) {
    final tanggal = DateTime.tryParse(nilai);
    if (tanggal == null) return nilai;

    final hari = tanggal.day.toString().padLeft(2, '0');
    final bulan = tanggal.month.toString().padLeft(2, '0');
    final tahun = tanggal.year.toString();

    return '$hari/$bulan/$tahun';
  }

  Future<void> _muat() async {
    try {
      final detail = await widget.dao.ambilDetail(widget.idPerhitungan);

      if (!mounted) return;

      if (detail == null) {
        _pesan('Perhitungan tidak ditemukan.');
        Navigator.pop(context);
        return;
      }

      final p = detail.perhitungan;

      setState(() {
        _namaJalan = p.namaJalan;
        _hlTeks = p.hlCm == null ? '-' : _keTeks(p.hlCm!);
        _tanggalTeks = _formatTanggal(p.createdAt);
        _beban = p.bebanAcuanTon;

        _dwakilMm = p.dwakilMm;
        _drMm = p.drMm;

        _jumlahTitikValid = detail.titik
            .where((t) => t.statusTitik == 'valid')
            .length;

        _hasilTersedia = p.dwakilMm != null;

        for (final t in detail.titik) {
          _titik.add(
            _FormTitik(
              sta: t.sta,
              d1: _keTeks(t.d1Mm),
              d3: _keTeks(t.d3Mm),
              tu: _keTeks(t.tuC),
              tp: _keTeks(t.tpC),
              musim: t.musim,
            ),
          );
        }

        if (_titik.isEmpty) {
          _titik.add(_FormTitik());
        }

        _memuat = false;
      });
    } catch (_) {
      if (!mounted) return;
      _pesan('Gagal memuat data pengujian.');
      setState(() => _memuat = false);
    }
  }

  void _tambahTitik() {
    setState(() {
      _titik.add(_FormTitik());
    });
  }

  void _hapusTitik(_FormTitik f) {
    if (_titik.length <= 1) return;

    setState(() {
      _titik.remove(f);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      f.dispose();
    });
  }

  double? _angka(String teks) {
    return double.tryParse(teks.trim().replaceAll(',', '.'));
  }

  String _keTeks(double nilai) {
    return nilai.toString().replaceAll('.', ',');
  }

  // NOTIFIKASI FLOATING DI BAGIAN ATAS LAYAR

  void _pesan(String teks) {
    if (!mounted) return;

    final berhasil =
        teks.toLowerCase().contains('berhasil') ||
        teks.toLowerCase().contains('tersimpan');

    // Hapus notifikasi sebelumnya jika masih tampil.
    _notifikasiTimer?.cancel();
    _notifikasiEntry?.remove();
    _notifikasiEntry = null;

    final overlay = Overlay.of(context);

    _notifikasiEntry = OverlayEntry(
      builder: (overlayContext) {
        final tinggiStatusBar =
            MediaQuery.of(overlayContext).padding.top;

        return Positioned(
          top: tinggiStatusBar + 12,
          left: 14,
          right: 14,
          child: Material(
            color: Colors.transparent,
            child: SafeArea(
              bottom: false,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF482E29),
                  borderRadius: BorderRadius.circular(17),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.20),
                      blurRadius: 14,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFFB9614C),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        berhasil
                            ? Icons.check_rounded
                            : Icons.info_outline_rounded,
                        color: const Color(0xFFFFFAF6),
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        teks,
                        style: const TextStyle(
                          color: Color(0xFFFFFAF6),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      onPressed: () {
                        _notifikasiTimer?.cancel();
                        _notifikasiEntry?.remove();
                        _notifikasiEntry = null;
                      },
                      icon: const Icon(
                        Icons.close_rounded,
                        color: Color(0xFFBFA99D),
                        size: 19,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 28,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    overlay.insert(_notifikasiEntry!);

    // Notifikasi otomatis hilang setelah 3 detik.
    _notifikasiTimer = Timer(
      const Duration(seconds: 3),
      () {
        _notifikasiEntry?.remove();
        _notifikasiEntry = null;
      },
    );
  }

  Future<void> _dialogMasalah(List<String> daftar) async {
    if (!mounted) return;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Data belum bisa dihitung'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final m in daftar)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(m),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Perbaiki'),
          ),
        ],
      ),
    );
  }

  Future<void> _hitung() async {
    if (_sedangHitung) return;

    final beban = _beban;

    if (beban == null || beban <= 0) {
      await _dialogMasalah([
        'Beban acuan di Data Ruas belum valid. Perbaiki di Data Ruas.',
      ]);
      return;
    }

    final input = <InputTitik>[];
    final masalah = <String>[];

    for (var i = 0; i < _titik.length; i++) {
      final f = _titik[i];

      if (f.kosong) continue;

      final label = 'Titik ${i + 1}';

      if (!f.lengkap) {
        masalah.add('$label: lengkapi semua isian titik ini.');
        continue;
      }

      final d1 = _angka(f.d1Ctrl.text);
      final d3 = _angka(f.d3Ctrl.text);
      final tu = _angka(f.tuCtrl.text);
      final tp = _angka(f.tpCtrl.text);

      if (d1 == null || d3 == null || tu == null || tp == null) {
        masalah.add('$label: isian harus berupa angka.');
        continue;
      }

      input.add(
        InputTitik(
          sta: f.staCtrl.text.trim(),
          d1Mm: d1,
          d3Mm: d3,
          tu: tu,
          tp: tp,
          bebanTon: beban,
          musim: f.musim,
        ),
      );
    }

    if (masalah.isNotEmpty) {
      await _dialogMasalah(masalah);
      return;
    }

    if (input.length < 2) {
      await _dialogMasalah([
        'Minimal 2 titik valid diperlukan.',
      ]);
      return;
    }

    setState(() {
      _sedangHitung = true;
    });

    try {
      await widget.layanan.hitungDanSimpanBenkelman(
        widget.idPerhitungan,
        input,
        waktu: DateTime.now(),
      );

      final detail = await widget.dao.ambilDetail(widget.idPerhitungan);

      if (!mounted) return;

      if (detail == null) {
        _pesan('Hasil perhitungan tidak ditemukan.');
        return;
      }

      final p = detail.perhitungan;

      setState(() {
        _dwakilMm = p.dwakilMm;
        _drMm = p.drMm;

        _jumlahTitikValid = detail.titik
            .where((t) => t.statusTitik == 'valid')
            .length;

        _hasilTersedia = p.dwakilMm != null;
      });

      if (_hasilTersedia) {
        _pesan('Perhitungan Benkelman berhasil disimpan.');
      } else {
        _pesan('Perhitungan tersimpan, tetapi hasil belum tersedia.');
      }
    } on ValidasiGagalException catch (e) {
      final pesan = e.temuan
          .where((t) => t.tingkat == TingkatValidasi.tolak)
          .map((t) => t.pesan)
          .toList();

      await _dialogMasalah(pesan);
    } catch (_) {
      _pesan('Gagal menghitung. Coba lagi.');
    } finally {
      if (mounted) {
        setState(() {
          _sedangHitung = false;
        });
      }
    }
  }

  void _lanjutLhr() {
    if (!_hasilTersedia) return;

    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => LhrLayar(
          layanan: widget.layanan,
          dao: widget.dao,
          idPerhitungan: widget.idPerhitungan,
        ),
      ),
    );
  }

  void _lihatRincian() {
    if (!_hasilTersedia) return;

    Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => HasilBenkelmanLayar(
          layanan: widget.layanan,
          dao: widget.dao,
          idPerhitungan: widget.idPerhitungan,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EEE8),
      body: _memuat
          ? const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFB9614C),
              ),
            )
          : BenkelmanTampilan(
              namaJalan: _namaJalan,
              tanggalTeks: _tanggalTeks,
              hlTeks: _hlTeks,
              bebanTeks: _beban == null ? '-' : _keTeks(_beban!),
              titik: [
                for (final f in _titik)
                  FormTitikData(
                    key: f,
                    staCtrl: f.staCtrl,
                    d1Ctrl: f.d1Ctrl,
                    d3Ctrl: f.d3Ctrl,
                    tuCtrl: f.tuCtrl,
                    tpCtrl: f.tpCtrl,
                    musim: f.musim,
                  ),
              ],
              sedangHitung: _sedangHitung,
              dwakilMm: _dwakilMm,
              drMm: _drMm,
              jumlahTitikValid: _jumlahTitikValid,
              hasilTersedia: _hasilTersedia,
              onTambahTitik: _tambahTitik,
              onHapusTitik: (key) => _hapusTitik(key as _FormTitik),
              onMusimBerubah: (key, musim) {
                setState(() {
                  (key as _FormTitik).musim = musim;
                });
              },
              onHitung: _hitung,
              onLanjutLhr: _lanjutLhr,
              onLihatRincian: _lihatRincian,
              onKembali: () => Navigator.pop(context),
            ),
    );
  }
}
