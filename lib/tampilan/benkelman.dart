
import 'package:flutter/material.dart';

class FormTitikData {
  const FormTitikData({
    required this.key,
    required this.staCtrl,
    required this.d1Ctrl,
    required this.d3Ctrl,
    required this.tuCtrl,
    required this.tpCtrl,
    required this.musim,
  });

  final Object key;
  final TextEditingController staCtrl;
  final TextEditingController d1Ctrl;
  final TextEditingController d3Ctrl;
  final TextEditingController tuCtrl;
  final TextEditingController tpCtrl;
  final String musim;
}

class BenkelmanTampilan extends StatelessWidget {
  const BenkelmanTampilan({
    super.key,
    required this.namaJalan,
    required this.tanggalTeks,
    required this.hlTeks,
    required this.bebanTeks,
    required this.titik,
    required this.sedangHitung,
    required this.dwakilMm,
    required this.drMm,
    required this.jumlahTitikValid,
    required this.hasilTersedia,
    required this.onTambahTitik,
    required this.onHapusTitik,
    required this.onMusimBerubah,
    required this.onHitung,
    required this.onLanjutLhr,
    required this.onLihatRincian,
    required this.onKembali,
  });

  final String namaJalan;
  final String tanggalTeks;
  final String hlTeks;
  final String bebanTeks;
  final List<FormTitikData> titik;

  final bool sedangHitung;
  final double? dwakilMm;
  final double? drMm;
  final int jumlahTitikValid;
  final bool hasilTersedia;

  final VoidCallback onTambahTitik;
  final void Function(Object key) onHapusTitik;
  final void Function(Object key, String musim) onMusimBerubah;
  final VoidCallback onHitung;
  final VoidCallback? onLanjutLhr;
  final VoidCallback onLihatRincian;
  final VoidCallback onKembali;

  static const Color background = Color(0xFFF7EEE8);
  static const Color primary = Color(0xFFB9614C);
  static const Color primaryDark = Color(0xFF914737);
  static const Color dark = Color(0xFF482E29);
  static const Color muted = Color(0xFF9B7C70);
  static const Color surface = Color(0xFFFFFAF6);

  String _format(double? value) {
    if (value == null) return '-';
    return value.toStringAsFixed(4).replaceAll('.', ',');
  }

  Widget _kartu({
    required Widget child,
    EdgeInsets padding = const EdgeInsets.all(16),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white, width: 1.8),
        boxShadow: [
          BoxShadow(
            color: dark.withValues(alpha: 0.045),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _header() {
    return Column(
      children: [
        Row(
          children: [
            InkWell(
              onTap: onKembali,
              borderRadius: BorderRadius.circular(30),
              child: Container(
                width: 43,
                height: 43,
                decoration: const BoxDecoration(
                  color: surface,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: dark,
                  size: 17,
                ),
              ),
            ),
            const SizedBox(width: 13),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Benkelman Beam',
                    style: TextStyle(
                      color: dark,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Input & hasil pengujian',
                    style: TextStyle(color: muted, fontSize: 12),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Text(
                '02 / 04',
                style: TextStyle(
                  color: primaryDark,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: const LinearProgressIndicator(
            value: 0.5,
            minHeight: 6,
            backgroundColor: Color(0xFFE9D7CC),
            valueColor: AlwaysStoppedAnimation(primaryDark),
          ),
        ),
      ],
    );
  }

  Widget _informasiRuas() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          const Icon(
            Icons.location_on_outlined,
            color: primary,
            size: 17,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              namaJalan,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: dark,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.calendar_today_outlined,
            color: muted,
            size: 13,
          ),
          const SizedBox(width: 5),
          Text(
            tanggalTeks,
            style: const TextStyle(
              color: muted,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    String? hint,
    bool angka = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: muted,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: angka
              ? const TextInputType.numberWithOptions(decimal: true)
              : TextInputType.text,
          style: const TextStyle(
            color: dark,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: Color(0xFFB9A59C),
              fontSize: 13,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 11,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: const BorderSide(
                color: primary,
                width: 1.2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _bebanTerkunci() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Beban aktual (ton)',
          style: TextStyle(
            color: muted,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFF3EAE4),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  bebanTeks,
                  style: const TextStyle(
                    color: dark,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Icon(
                Icons.lock_outline_rounded,
                color: muted,
                size: 15,
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Mengikuti beban acuan dari Data Ruas',
          style: TextStyle(color: muted, fontSize: 9),
        ),
      ],
    );
  }

  Widget _musim(FormTitikData f) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Kondisi musim',
          style: TextStyle(
            color: muted,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          initialValue: f.musim,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: dark,
          ),
          style: const TextStyle(
            color: dark,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 9,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
          ),
          items: const [
            DropdownMenuItem(
              value: 'kemarau',
              child: Text('Kemarau (Ca 1,20)'),
            ),
            DropdownMenuItem(
              value: 'hujan',
              child: Text('Hujan (Ca 0,90)'),
            ),
          ],
          onChanged: (value) {
            if (value != null) {
              onMusimBerubah(f.key, value);
            }
          },
        ),
      ],
    );
  }

  Widget _kartuTitik(int index, FormTitikData f) {
    return _kartu(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'STA ${index + 1}',
                  style: const TextStyle(
                    color: dark,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (titik.length > 1)
                IconButton(
                  onPressed: () => onHapusTitik(f.key),
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Hapus STA',
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: muted,
                    size: 21,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 5),
          _field(
            controller: f.staCtrl,
            label: 'STA',
            hint: 'Contoh 0+100',
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              Expanded(
                child: _field(
                  controller: f.d1Ctrl,
                  label: 'd1 (mm)',
                  angka: true,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _field(
                  controller: f.d3Ctrl,
                  label: 'd3 (mm)',
                  angka: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              Expanded(
                child: _field(
                  controller: f.tuCtrl,
                  label: 'Tu (°C)',
                  angka: true,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _field(
                  controller: f.tpCtrl,
                  label: 'Tp (°C)',
                  angka: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          _bebanTerkunci(),
          const SizedBox(height: 12),
          _musim(f),
        ],
      ),
    );
  }

  Widget _tombolTambah() {
    return SizedBox(
      height: 52,
      child: OutlinedButton.icon(
        onPressed: onTambahTitik,
        icon: const Icon(Icons.add_rounded, size: 19),
        label: const Text(
          'Tambah STA',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryDark,
          side: const BorderSide(color: Color(0xFFE8CFC3)),
          minimumSize: const Size(0, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }

  Widget _tombolHitung() {
    return SizedBox(
      height: 52,
      child: ElevatedButton(
        onPressed: sedangHitung ? null : onHitung,
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: muted,
          elevation: 2,
          minimumSize: const Size(0, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: sedangHitung
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : const Text(
                'Hitung lanjutan',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
      ),
    );
  }

  Widget _hasilNilai(String label, String value, String satuan) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: muted, fontSize: 11),
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Flexible(
              child: Text(
                value,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: primaryDark,
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 5),
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                satuan,
                style: const TextStyle(color: muted, fontSize: 10),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _hasilCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFF9F0),
            Color(0xFFF4D6B6),
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hasil perhitungan',
            style: TextStyle(
              color: dark,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _hasilNilai(
                  'Dwakil',
                  _format(dwakilMm),
                  'mm',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _hasilNilai(
                  'dR',
                  _format(drMm),
                  'mm',
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Titik STA valid',
                  style: TextStyle(color: muted, fontSize: 11),
                ),
                Text(
                  '$jumlahTitikValid titik',
                  style: const TextStyle(
                    color: primaryDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: onLihatRincian,
              icon: const Icon(
                Icons.description_outlined,
                size: 17,
              ),
              label: const Text(
                'Lihat rincian perhitungan',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: TextButton.styleFrom(
                foregroundColor: primaryDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tombolUtama() {
    return SizedBox(
      width: double.infinity,
      height: 53,
      child: ElevatedButton(
        onPressed: hasilTersedia ? onLanjutLhr : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryDark,
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFFD8BDB2),
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Text(
          'Lanjut ke Input LHR',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: _header(),
          ),
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 17, 20, 20),
              children: [
                _informasiRuas(),
                for (var i = 0; i < titik.length; i++) ...[
                  _kartuTitik(i, titik[i]),
                  const SizedBox(height: 12),
                ],
                Row(
                  children: [
                    Expanded(child: _tombolTambah()),
                    const SizedBox(width: 10),
                    Expanded(child: _tombolHitung()),
                  ],
                ),
                if (hasilTersedia) ...[
                  const SizedBox(height: 12),
                  _hasilCard(),
                  const SizedBox(height: 12),
                  _tombolUtama(),
                ],
                const SizedBox(height: 15),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
