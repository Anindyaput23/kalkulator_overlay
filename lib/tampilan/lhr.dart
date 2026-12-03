
import 'package:flutter/material.dart';

class KodeLhrItem {
  const KodeLhrItem({
    required this.kode,
    required this.label,
    required this.controller,
  });

  final String kode;
  final String label;
  final TextEditingController controller;
}

class LhrTampilan extends StatelessWidget {
  const LhrTampilan({
    super.key,
    required this.memuat,
    required this.sedangHitung,
    required this.tahunCtrl,
    required this.ddCtrl,
    required this.jenisDipilih,
    required this.jenisItems,
    required this.kategoriDipilih,
    required this.kategoriItems,
    required this.lajurDipilih,
    required this.lajurItems,
    required this.kodeItems,
    required this.onJenisBerubah,
    required this.onKategoriBerubah,
    required this.onLajurBerubah,
    required this.onHitung,
    this.umurRencanaTeks,
  });

  final bool memuat;
  final bool sedangHitung;
  final TextEditingController tahunCtrl;
  final TextEditingController ddCtrl;

  final String jenisDipilih;
  final Map<String, String> jenisItems;

  final String kategoriDipilih;
  final Map<String, String> kategoriItems;

  final int lajurDipilih;
  final Map<int, String> lajurItems;

  final List<KodeLhrItem> kodeItems;

  final ValueChanged<String?> onJenisBerubah;
  final ValueChanged<String?> onKategoriBerubah;
  final ValueChanged<int?> onLajurBerubah;
  final VoidCallback onHitung;

  final String? umurRencanaTeks;

  static const Color _latar = Color(0xFFF8EEE7);
  static const Color _putih = Color(0xFFFFFCF9);
  static const Color _utama = Color(0xFF9A5142);
  static const Color _gelap = Color(0xFF392A25);
  static const Color _sekunder = Color(0xFF80665B);
  static const Color _garis = Color(0xFFEAD9CE);

  Widget _tombolKembali(BuildContext context) {
    return SizedBox(
      width: 42,
      height: 42,
      child: Material(
        color: Colors.white,
        shape: const CircleBorder(),
        child: IconButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.chevron_left_rounded,
            color: _gelap,
            size: 25,
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      children: [
        _tombolKembali(context),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Input LHR & CESA',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: _gelap,
                ),
              ),
              Text(
                'Data lalu lintas dan umur rencana',
                style: TextStyle(
                  fontSize: 11,
                  color: _sekunder,
                ),
              ),
            ],
          ),
        ),
        _tahap('03 / 04'),
      ],
    );
  }

  Widget _tahap(String teks) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: _putih,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        teks,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: _utama,
        ),
      ),
    );
  }

  Widget _kartu({
    required String judul,
    required List<Widget> isi,
    IconData? ikon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _putih,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: _utama.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (ikon != null) ...[
                Icon(ikon, color: _utama, size: 19),
                const SizedBox(width: 8),
              ],
              Text(
                judul,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: _gelap,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...isi,
        ],
      ),
    );
  }

  InputDecoration _dekorasi(
    String label, {
    String? helper,
  }) {
    return InputDecoration(
      labelText: label,
      helperText: helper,
      labelStyle: const TextStyle(
        fontSize: 12,
        color: _sekunder,
      ),
      helperStyle: const TextStyle(
        fontSize: 10,
        color: _sekunder,
      ),
      filled: true,
      fillColor: const Color(0xFFFFF8F3),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 13,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _garis),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: _utama,
          width: 1.3,
        ),
      ),
    );
  }

  Widget _input(
    TextEditingController controller,
    String label, {
    TextInputType keyboardType = TextInputType.text,
    String? helper,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: _gelap,
      ),
      decoration: _dekorasi(label, helper: helper),
    );
  }

  Widget _dropdown<T>({
    required String label,
    required T value,
    required Map<T, String> items,
    required ValueChanged<T?> onChanged,
    String? helper,
  }) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      isExpanded: true,
      decoration: _dekorasi(label, helper: helper),
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: _gelap,
      ),
      icon: const Icon(
        Icons.keyboard_arrow_down_rounded,
        color: _gelap,
      ),
      items: [
        for (final e in items.entries)
          DropdownMenuItem<T>(
            value: e.key,
            child: Text(
              e.value,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: onChanged,
    );
  }

  Widget _parameterSurvei() {
    return _kartu(
      judul: 'Parameter survei',
      ikon: Icons.tune_rounded,
      isi: [
        Row(
          children: [
            Expanded(
              child: _input(
                tahunCtrl,
                'Tahun survei',
                keyboardType: TextInputType.number,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _dropdown<String>(
                label: 'Jenis pekerjaan',
                value: jenisDipilih,
                items: jenisItems,
                onChanged: onJenisBerubah,
              ),
            ),
          ],
        ),
        if (umurRencanaTeks != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: const Color(0xFFF5E8E0),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_month_outlined,
                  color: _utama,
                  size: 19,
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Umur rencana',
                    style: TextStyle(
                      fontSize: 12,
                      color: _sekunder,
                    ),
                  ),
                ),
                Text(
                  umurRencanaTeks!,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: _utama,
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 12),
        _dropdown<String>(
          label: 'Kategori pertumbuhan',
          value: kategoriDipilih,
          items: kategoriItems,
          onChanged: onKategoriBerubah,
          helper: 'Pilih kategori pertumbuhan sesuai kondisi jalan.',
        ),
        const SizedBox(height: 12),
        _dropdown<int>(
          label: 'Jumlah lajur tiap arah',
          value: lajurDipilih,
          items: lajurItems,
          onChanged: onLajurBerubah,
          helper: 'DL mengikuti jumlah lajur yang dipilih.',
        ),
        const SizedBox(height: 12),
        _input(
          ddCtrl,
          'DD',
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          helper: 'Nilai awal 0,5 untuk jalan dua arah.',
        ),
      ],
    );
  }

  Widget _daftarLhr() {
    return _kartu(
      judul: 'Data LHR kendaraan',
      ikon: Icons.local_shipping_outlined,
      isi: [
        const Text(
          'Masukkan jumlah kendaraan per hari. Kolom kosong dianggap 0.',
          style: TextStyle(
            fontSize: 11,
            color: _sekunder,
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < kodeItems.length; i++) ...[
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      kodeItems[i].kode,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: _gelap,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      kodeItems[i].label,
                      style: const TextStyle(
                        fontSize: 10,
                        color: _sekunder,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 105,
                child: TextField(
                  controller: kodeItems[i].controller,
                  textAlign: TextAlign.right,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _gelap,
                  ),
                  decoration: InputDecoration(
                    hintText: '0',
                    filled: true,
                    fillColor: const Color(0xFFFFF8F3),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: const BorderSide(color: _garis),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(13),
                      borderSide: const BorderSide(color: _utama),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (i != kodeItems.length - 1) ...[
            const SizedBox(height: 12),
            const Divider(height: 1, color: _garis),
            const SizedBox(height: 12),
          ],
        ],
      ],
    );
  }

  Widget _tombolHitung() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: FilledButton(
        onPressed: sedangHitung ? null : onHitung,
        style: FilledButton.styleFrom(
          backgroundColor: _utama,
          foregroundColor: Colors.white,
          disabledBackgroundColor: _utama.withValues(alpha: 0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          elevation: 2,
        ),
        child: sedangHitung
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calculate_outlined, size: 19),
                  SizedBox(width: 8),
                  Text(
                    'Hitung CESA',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _latar,
      body: SafeArea(
        child: memuat
            ? const Center(
                child: CircularProgressIndicator(color: _utama),
              )
            : Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                      children: [
                        _header(context),
                        const SizedBox(height: 14),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: const LinearProgressIndicator(
                            value: 0.75,
                            minHeight: 5,
                            backgroundColor: _garis,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              _utama,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        _parameterSurvei(),
                        const SizedBox(height: 14),
                        _daftarLhr(),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                    color: _latar,
                    child: _tombolHitung(),
                  ),
                ],
              ),
      ),
    );
  }
}
