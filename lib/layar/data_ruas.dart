import 'package:flutter/material.dart';

import '../data/perhitungan_dao.dart';
import '../layanan/perhitungan.dart';
import '../tampilan/data_ruas.dart';
import '../validasi/validasi_input.dart';

class DataRuasLayar extends StatefulWidget {
  const DataRuasLayar({
    super.key,
    required this.layanan,
    required this.dao,
    this.idPerhitungan,
  });

  final PerhitunganLayanan layanan;
  final PerhitunganDao dao;

  /// null untuk dokumen baru. Berisi id untuk edit.
  final String? idPerhitungan;

  @override
  State<DataRuasLayar> createState() => _DataRuasLayarState();
}

class _DataRuasLayarState extends State<DataRuasLayar> {
  final _formKey = GlobalKey<FormState>();
  final _namaCtrl = TextEditingController();
  final _hlCtrl = TextEditingController();
  final _bebanCtrl = TextEditingController();

  String _kelas = 'lokal';
  bool _sedangSimpan = false;
  bool _memuat = false;

  static const _pilihanKelas = {
    'arteri': 'Arteri',
    'kolektor': 'Kolektor',
    'lokal': 'Lokal',
  };

  @override
  void initState() {
    super.initState();
    if (widget.idPerhitungan != null) _muatEdit(widget.idPerhitungan!);
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _hlCtrl.dispose();
    _bebanCtrl.dispose();
    super.dispose();
  }

  Future<void> _muatEdit(String id) async {
    setState(() => _memuat = true);
    final detail = await widget.dao.ambilDetail(id);
    if (!mounted) return;
    if (detail == null) {
      _tampilkanPesan('Perhitungan tidak ditemukan.');
      Navigator.pop(context);
      return;
    }
    final p = detail.perhitungan;
    setState(() {
      _namaCtrl.text = p.namaJalan;
      _kelas = p.kelasJalan;
      _hlCtrl.text = (p.hlCm ?? '').toString().replaceAll('.', ',');
      _bebanCtrl.text = p.bebanAcuanTon.toString().replaceAll('.', ',');
      _memuat = false;
    });
  }

  /// Mengubah "0,34" menjadi 0.34. Kembali null jika bukan angka.
  double? _angka(String teks) =>
      double.tryParse(teks.trim().replaceAll(',', '.'));

  String? _validasiNama(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Nama ruas wajib diisi.' : null;

  String? _validasiHl(String? v) {
    final h = _angka(v ?? '');
    if (h == null) return 'HL harus berupa angka.';
    if (h <= 0) return 'HL harus lebih dari 0 cm.';
    return null;
  }

  String? _validasiBeban(String? v) {
    final b = _angka(v ?? '');
    if (b == null) return 'Beban acuan harus berupa angka.';
    if (b <= 0) return 'Beban acuan harus lebih dari 0 ton.';
    return null;
  }

  Future<void> _simpan() async {
    if (_sedangSimpan) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final hl = _angka(_hlCtrl.text);
    final beban = _angka(_bebanCtrl.text);

    setState(() => _sedangSimpan = true);
    try {
      final idSimpan = await widget.layanan.simpanDataRuas(
        DataRuas(
          id: widget.idPerhitungan,
          namaJalan: _namaCtrl.text,
          kelasJalan: _kelas,
          hlCm: hl ?? 0,
          bebanTon: beban,
        ),
        waktu: DateTime.now(),
      );
      if (!mounted) return;
      Navigator.pop(context, idSimpan);
    } on ValidasiGagalException catch (e) {
      _tampilkanPesan(e.toString());
    } catch (_) {
      _tampilkanPesan('Gagal menyimpan. Coba lagi.');
    } finally {
      if (mounted) setState(() => _sedangSimpan = false);
    }
  }

  void _tampilkanPesan(String teks) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(teks)));
  }

  @override
  Widget build(BuildContext context) {
    return DataRuasTampilan(
      judul: widget.idPerhitungan == null ? 'Data Ruas' : 'Edit Data Ruas',
      formKey: _formKey,
      namaCtrl: _namaCtrl,
      hlCtrl: _hlCtrl,
      bebanCtrl: _bebanCtrl,
      kelas: _kelas,
      pilihanKelas: _pilihanKelas,
      memuat: _memuat,
      sedangSimpan: _sedangSimpan,
      validasiNama: _validasiNama,
      validasiHl: _validasiHl,
      validasiBeban: _validasiBeban,
      onKelasBerubah: (v) => setState(() => _kelas = v ?? 'lokal'),
      onSimpan: _simpan,
    );
  }
}
