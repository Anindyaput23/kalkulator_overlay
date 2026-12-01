
import 'package:flutter/material.dart';

class BerandaTampilan extends StatefulWidget {
  const BerandaTampilan({
    super.key,
    required this.onPerhitunganBaru,
    required this.onRiwayat,
    required this.onPengaturan,
  });

  final VoidCallback onPerhitunganBaru;
  final VoidCallback onRiwayat;
  final VoidCallback onPengaturan;

  @override
  State<BerandaTampilan> createState() => _BerandaTampilanState();
}

class _BerandaTampilanState extends State<BerandaTampilan> {
  int _selectedIndex = 0;

  // Color palette SIPERJAL
  static const Color background = Color(0xFFF7EEE8);
  static const Color terracotta = Color(0xFFB65F4B);
  static const Color darkBrown = Color(0xFF432B27);
  static const Color softBrown = Color(0xFF8C685D);
  static const Color cream = Color(0xFFFFF9F4);
  static const Color green = Color(0xFF47834D);

  void _onNavigationTap(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        break;
      case 1:
        widget.onPerhitunganBaru();
        break;
      case 2:
        widget.onRiwayat();
        break;
      case 3:
        widget.onPengaturan();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(12, 14, 12, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 8),
              const Text(
                'Pekerjaan Saya',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: darkBrown,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 8),
              _lastJobCard(),
              const SizedBox(height: 10),
              _statistics(),
              const SizedBox(height: 10),
              _completedJobCard(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _bottomNavigation(),
      floatingActionButton: FloatingActionButton(
        onPressed: widget.onPerhitunganBaru,
        backgroundColor: terracotta,
        foregroundColor: Colors.white,
        elevation: 3,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }

  // HEADER
  Widget _header() {
    return Row(
      children: [
        Container(
          width: 29,
          height: 29,
          decoration: const BoxDecoration(
            color: terracotta,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Text(
            'AN',
            style: TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 9),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, Andi',
                style: TextStyle(
                  color: darkBrown,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Petugas',
                style: TextStyle(
                  color: softBrown,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 29,
          height: 29,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.8),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Text(
            'Aa',
            style: TextStyle(
              color: darkBrown,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 11,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: cream,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            '3 pekerjaan',
            style: TextStyle(
              color: darkBrown,
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // LAST JOB CARD
  Widget _lastJobCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFB77F74),
            Color(0xFF512F2B),
          ],
        ),
        borderRadius: BorderRadius.circular(19),
        boxShadow: [
          BoxShadow(
            color: darkBrown.withValues(alpha: 0.12),
            blurRadius: 9,
            offset: const Offset(0, 4),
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
                  'TERAKHIR DIKERJAKAN',
                  style: TextStyle(
                    color: Color(0xFFFFE8DF),
                    fontSize: 8,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Jl. Tirta Raya',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Kolektor · Benkelman Beam',
                  style: TextStyle(
                    color: Color(0xFFFFE9E0),
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 7),
                InkWell(
                  onTap: widget.onPerhitunganBaru,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD9A49A),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Lanjutkan →',
                      style: TextStyle(
                        color: Color(0xFF60372F),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 53,
            height: 53,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const CircularProgressIndicator(
                  value: 0.5,
                  strokeWidth: 4,
                  backgroundColor: Color(0x55FFFFFF),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Color(0xFFFFE4D9),
                  ),
                ),
                const Text(
                  '2/4',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // STATISTICS
  Widget _statistics() {
    return Row(
      children: [
        Expanded(
          child: _statCard(
            number: '1',
            label: 'Dalam proses',
            numberColor: terracotta,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _statCard(
            number: '2',
            label: 'Selesai',
            numberColor: green,
          ),
        ),
      ],
    );
  }

  Widget _statCard({
    required String number,
    required String label,
    required Color numberColor,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(11, 9, 11, 9),
      decoration: BoxDecoration(
        color: cream,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            number,
            style: TextStyle(
              color: numberColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: softBrown,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  // COMPLETED JOB
  Widget _completedJobCard() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: cream,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: Colors.white,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: green,
                width: 2,
              ),
            ),
            child: const Icon(
              Icons.check,
              color: green,
              size: 19,
            ),
          ),
          const SizedBox(width: 9),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Jl. Pahlawan',
                  style: TextStyle(
                    color: darkBrown,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Benkelman · LHR · CESA',
                  style: TextStyle(
                    color: softBrown,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF2E7),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  'Selesai',
                  style: TextStyle(
                    color: green,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                '18 Nov',
                style: TextStyle(
                  color: softBrown,
                  fontSize: 9,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // BOTTOM NAVIGATION
  Widget _bottomNavigation() {
    const items = [
      (Icons.home_rounded, 'Beranda'),
      (Icons.description_outlined, 'Hitung'),
      (Icons.bar_chart_rounded, 'Hasil'),
      (Icons.person_outline_rounded, 'Akun'),
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 5, 12, 9),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: cream,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: Colors.white,
                  ),
                ),
                child: Row(
                  children: List.generate(items.length, (index) {
                    final selected = _selectedIndex == index;

                    return Expanded(
                      child: InkWell(
                        onTap: () => _onNavigationTap(index),
                        borderRadius: BorderRadius.circular(25),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              items[index].$1,
                              size: 17,
                              color: selected
                                  ? terracotta
                                  : softBrown,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              items[index].$2,
                              style: TextStyle(
                                fontSize: 9,
                                color: selected
                                    ? terracotta
                                    : softBrown,
                                fontWeight: selected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const SizedBox(width: 0),
          ],
        ),
      ),
    );
  }
}
