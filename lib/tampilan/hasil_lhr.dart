
import 'package:flutter/material.dart';

class BarisLhr {
  const BarisLhr(this.label, this.nilai);

  final String label;
  final String nilai;
}

class KendaraanLhrTampilan {
  const KendaraanLhrTampilan({
    required this.judul,
    required this.baris,
  });

  final String judul;
  final List<BarisLhr> baris;
}

class HasilLhrTampilan extends StatelessWidget {
  const HasilLhrTampilan({
    super.key,
    required this.namaJalan,
    required this.parameter,
    required this.ringkasan,
    required this.rumus,
    required this.kendaraan,
  });

  final String namaJalan;
  final List<BarisLhr> parameter;
  final List<BarisLhr> ringkasan;
  final List<String> rumus;
  final List<KendaraanLhrTampilan> kendaraan;

  static const Color background = Color(0xFFF7EEE8);
  static const Color cardColor = Color(0xFFFFFAF6);
  static const Color terracotta = Color(0xFF914737);
  static const Color dark = Color(0xFF482E29);
  static const Color muted = Color(0xFF9B7C70);
  static const Color borderColor = Color(0xFFEBD8CE);

  Widget _header(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () => Navigator.pop(context),
          borderRadius: BorderRadius.circular(30),
          child: Container(
            width: 43,
            height: 43,
            decoration: const BoxDecoration(
              color: cardColor,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 17,
              color: dark,
            ),
          ),
        ),
        const SizedBox(width: 13),
        const Expanded(
          child: Text(
            'Hasil LHR dan CESA',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(25),
          ),
          child: const Text(
            'LHR',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: terracotta,
            ),
          ),
        ),
      ],
    );
  }

  Widget _kartuData({
    required String judul,
    required IconData ikon,
    required List<BarisLhr> data,
    bool sorot = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: sorot ? const Color(0xFFF5E3DA) : cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: dark.withValues(alpha: 0.04),
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  ikon,
                  color: terracotta,
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                judul,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: dark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          for (int i = 0; i < data.length; i++) ...[
            _baris(data[i]),
            if (i != data.length - 1)
              const Divider(
                height: 17,
                thickness: 0.7,
                color: Color(0xFFF0E5DF),
              ),
          ],
        ],
      ),
    );
  }

  Widget _baris(BarisLhr b) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 6,
          child: Text(
            b.label,
            style: const TextStyle(
              fontSize: 12,
              color: muted,
              height: 1.5,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 4,
          child: Text(
            b.nilai,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: dark,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _kartuRumus() {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Theme(
        data: ThemeData().copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          childrenPadding: const EdgeInsets.fromLTRB(
            16, 0, 16, 16,
          ),
          leading: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFF4E3DA),
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.functions_rounded,
              color: terracotta,
              size: 19,
            ),
          ),
          title: const Text(
            'Rumus perhitungan',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
          iconColor: terracotta,
          collapsedIconColor: terracotta,
          children: [
            for (int i = 0; i < rumus.length; i++)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 9),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  rumus[i],
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.6,
                    color: dark,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _kartuKendaraan(
    KendaraanLhrTampilan k,
    int nomor,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: dark.withValues(alpha: 0.035),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFF4E3DA),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$nomor',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: terracotta,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text(
                    k.judul,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: dark,
                      height: 1.4,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          const Divider(
            height: 1,
            color: Color(0xFFF0E5DF),
          ),
          const SizedBox(height: 11),
          for (int i = 0; i < k.baris.length; i++) ...[
            _baris(k.baris[i]),
            if (i != k.baris.length - 1)
              const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 25),
          children: [
            _header(context),
            const SizedBox(height: 25),

            const Text(
              'HASIL PERHITUNGAN',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.1,
                color: muted,
              ),
            ),
            const SizedBox(height: 7),

            Text(
              namaJalan,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 18),

            _kartuData(
              judul: 'Parameter',
              ikon: Icons.tune_rounded,
              data: parameter,
            ),
            const SizedBox(height: 13),

            _kartuData(
              judul: 'Ringkasan',
              ikon: Icons.analytics_outlined,
              data: ringkasan,
              sorot: true,
            ),
            const SizedBox(height: 13),

            _kartuRumus(),
            const SizedBox(height: 22),

            const Text(
              'Per golongan kendaraan',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: dark,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Rincian nilai lalu lintas setiap golongan kendaraan',
              style: TextStyle(
                fontSize: 11,
                color: muted,
              ),
            ),
            const SizedBox(height: 13),

            for (int i = 0; i < kendaraan.length; i++)
              _kartuKendaraan(kendaraan[i], i + 1),
          ],
        ),
      ),
    );
  }
}
