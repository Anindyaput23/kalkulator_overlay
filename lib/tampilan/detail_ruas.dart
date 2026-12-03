
import 'package:flutter/material.dart';

class BarisDetail {
  const BarisDetail(this.label, this.nilai);

  final String label;
  final String nilai;
}

class DetailRuasTampilan extends StatelessWidget {
  const DetailRuasTampilan({
    super.key,
    required this.namaJalan,
    required this.kartuRuas,
    required this.kartuStatus,
  });

  final String namaJalan;
  final List<BarisDetail> kartuRuas;
  final List<BarisDetail> kartuStatus;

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
            'Detail Data Ruas',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: dark,
            ),
          ),
        ),
      ],
    );
  }

  Widget _kartu({
    required String judul,
    required IconData ikon,
    required List<BarisDetail> data,
  }) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: cardColor,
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
                  color: const Color(0xFFF4E3DA),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  ikon,
                  size: 18,
                  color: terracotta,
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

  Widget _baris(BarisDetail b) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: Text(
            b.label,
            style: const TextStyle(
              fontSize: 12,
              color: muted,
              height: 1.5,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 5,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
          children: [
            _header(context),
            const SizedBox(height: 25),

            const Text(
              'INFORMASI RUAS JALAN',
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

            _kartu(
              judul: 'Data ruas',
              ikon: Icons.route_rounded,
              data: kartuRuas,
            ),
            const SizedBox(height: 14),

            _kartu(
              judul: 'Riwayat data',
              ikon: Icons.history_rounded,
              data: kartuStatus,
            ),
          ],
        ),
      ),
    );
  }
}
