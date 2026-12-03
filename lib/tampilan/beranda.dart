
import 'package:flutter/material.dart';

import '../model/perhitungan.dart';

class BerandaTampilan extends StatefulWidget {
  const BerandaTampilan({
    super.key,
    required this.daftarPerhitungan,
    required this.sedangMemuat,
    required this.onPerhitunganBaru,
    required this.onRiwayat,
    required this.onPengaturan,
  });

  final List<Perhitungan> daftarPerhitungan;
  final bool sedangMemuat;
  final VoidCallback onPerhitunganBaru;
  final VoidCallback onRiwayat;
  final VoidCallback onPengaturan;

  @override
  State<BerandaTampilan> createState() => _BerandaTampilanState();
}

class _BerandaTampilanState extends State<BerandaTampilan> {
  int _selectedIndex = 0;

  static const Color background = Color(0xFFF7EEE8);
  static const Color primary = Color(0xFFB9614C);
  static const Color dark = Color(0xFF482E29);
  static const Color muted = Color(0xFF9B7C70);
  static const Color surface = Color(0xFFFFFAF6);
  static const Color green = Color(0xFF56875C);

  List<Perhitungan> get _selesai => widget.daftarPerhitungan
      .where((p) => p.statusTahap == 'selesai')
      .toList();

  List<Perhitungan> get _proses => widget.daftarPerhitungan
      .where((p) => p.statusTahap != 'selesai')
      .toList();

  Perhitungan? get _terakhir {
    if (widget.daftarPerhitungan.isEmpty) return null;
    return widget.daftarPerhitungan.first;
  }

  String _formatTanggal(String tanggal) {
    try {
      final parsed = DateTime.parse(tanggal).toLocal();
      final hari = parsed.day.toString().padLeft(2, '0');
      final bulan = parsed.month.toString().padLeft(2, '0');
      final tahun = parsed.year.toString();

      return '$hari-$bulan-$tahun';
    } catch (_) {
      return tanggal;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                color: primary,
                onRefresh: () async {
                  // Data dimuat ulang ketika halaman dibuka kembali.
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding: const EdgeInsets.fromLTRB(20, 17, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _header(),
                      const SizedBox(height: 32),
                      _pageTitle(),
                      const SizedBox(height: 20),
                      _latestWorkCard(),
                      const SizedBox(height: 14),
                      _statistics(),
                      const SizedBox(height: 16),
                      _newCalculationButton(),
                      const SizedBox(height: 29),
                      _completedHeader(),
                      const SizedBox(height: 14),
                      _completedList(),
                    ],
                  ),
                ),
              ),
            ),
            _bottomArea(),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: primary,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(
            Icons.alt_route_rounded,
            color: Colors.white,
            size: 25,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'SIPERJAL',
          style: TextStyle(
            color: dark,
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.7,
          ),
        ),
      ],
    );
  }

  Widget _pageTitle() {
    return const Text(
      'Pekerjaan Saya',
      style: TextStyle(
        color: dark,
        fontSize: 25,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.6,
      ),
    );
  }

  Widget _latestWorkCard() {
    final pekerjaan = _terakhir;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFFB77D70),
            Color(0xFF59352F),
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: dark.withValues(alpha: 0.13),
            blurRadius: 17,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'RUANG KERJA',
                  style: TextStyle(
                    color: Color(0xFFFFE7DD),
                    fontSize: 10,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 17),
                if (widget.sedangMemuat)
                  const Text(
                    'Memuat pekerjaan...',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  )
                else if (pekerjaan != null) ...[
                  Text(
                    pekerjaan.namaJalan,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _formatTanggal(pekerjaan.updatedAt),
                    style: const TextStyle(
                      color: Color(0xFFFFE4D9),
                      fontSize: 12,
                    ),
                  ),
                ] else ...[
                  const Text(
                    'Belum ada pekerjaan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Perhitungan yang kamu kerjakan akan muncul di sini.',
                    style: TextStyle(
                      color: Color(0xFFFFE4D9),
                      fontSize: 11,
                      height: 1.6,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.13),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.25),
                width: 1.5,
              ),
            ),
            child: const Icon(
              Icons.route_rounded,
              color: Colors.white,
              size: 29,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statistics() {
    return Row(
      children: [
        Expanded(
          child: _statCard(
            icon: Icons.timelapse_rounded,
            value: widget.sedangMemuat ? '—' : '${_proses.length}',
            label: 'Dalam proses',
            iconColor: primary,
            iconBackground: const Color(0xFFF5E6DE),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard(
            icon: Icons.check_circle_outline_rounded,
            value: widget.sedangMemuat ? '—' : '${_selesai.length}',
            label: 'Selesai',
            iconColor: green,
            iconBackground: const Color(0xFFE9EDDF),
          ),
        ),
      ],
    );
  }

  Widget _statCard({
    required IconData icon,
    required String value,
    required String label,
    required Color iconColor,
    required Color iconBackground,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: const Color(0xFFEFE1D8),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 39,
            height: 39,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 21,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    color: iconColor,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Tombol perhitungan baru dipindahkan dari navigasi bawah.
  Widget _newCalculationButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onPerhitunganBaru,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 15,
          ),
          decoration: BoxDecoration(
            color: primary,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: primary.withValues(alpha: 0.20),
                blurRadius: 12,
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
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.add_rounded,
                  color: Colors.white,
                  size: 25,
                ),
              ),
              const SizedBox(width: 13),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Buat Perhitungan Baru',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Mulai pengolahan data ruas jalan',
                      style: TextStyle(
                        color: Color(0xFFFFE7DD),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_rounded,
                color: Colors.white,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _completedHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Selesai Terbaru',
          style: TextStyle(
            color: dark,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        GestureDetector(
          onTap: widget.onRiwayat,
          child: const Text(
            'Lihat riwayat  →',
            style: TextStyle(
              color: primary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _completedList() {
    if (widget.sedangMemuat) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: CircularProgressIndicator(color: primary),
        ),
      );
    }

    if (_selesai.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(19),
          border: Border.all(
            color: const Color(0xFFEFE1D8),
          ),
        ),
        child: const Row(
          children: [
            Icon(
              Icons.check_circle_outline_rounded,
              color: green,
              size: 35,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Belum ada perhitungan selesai',
                    style: TextStyle(
                      color: dark,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Perhitungan yang sudah selesai akan muncul di sini.',
                    style: TextStyle(
                      color: muted,
                      fontSize: 10,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final dataTerbaru = _selesai.take(3).toList();

    return Column(
      children: dataTerbaru.map((p) {
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: const Color(0xFFEFE1D8),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFE9EDDF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: green,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.namaJalan,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: dark,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _formatTanggal(p.updatedAt),
                      style: const TextStyle(
                        color: muted,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.verified_rounded,
                color: green,
                size: 19,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _bottomArea() {
    return SizedBox(
      height: 82,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 4, 14, 8),
        child: Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(35),
            border: Border.all(
              color: const Color(0xFFEFE1D8),
            ),
            boxShadow: [
              BoxShadow(
                color: dark.withValues(alpha: 0.09),
                blurRadius: 18,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              _navItem(0, Icons.home_rounded, 'Beranda'),
              _navItem(1, Icons.history_rounded, 'Riwayat'),
              _navItem(2, Icons.settings_outlined, 'Pengaturan'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    final selected = _selectedIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });

          if (index == 1) widget.onRiwayat();
          if (index == 2) widget.onPengaturan();
        },
        borderRadius: BorderRadius.circular(25),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 20,
                color: selected ? primary : muted,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected ? primary : muted,
                  fontSize: 9,
                  fontWeight: selected
                      ? FontWeight.w700
                      : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
