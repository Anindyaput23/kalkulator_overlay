
import 'package:flutter/material.dart';

const Color _warnaLatar = Color(0xFFFAF6F1);
const Color _warnaUtama = Color(0xFF9B5D43);
const Color _warnaTeks = Color(0xFF342A25);
const Color _warnaSekunder = Color(0xFF81746D);
const Color _warnaGaris = Color(0xFFEDE2D9);
const Color _warnaKartu = Color(0xFFFFFCF9);

class ItemDaftar {
  const ItemDaftar({
    required this.id,
    required this.judul,
    required this.subjudul,
  });

  final String id;
  final String judul;
  final String subjudul;
}

class DaftarPerhitunganTampilan extends StatelessWidget {
  const DaftarPerhitunganTampilan({
    super.key,
    required this.memuat,
    required this.galat,
    required this.items,
    required this.onBuka,
    required this.onEdit,
    required this.onHapus,
    required this.onTambah,
  });

  final bool memuat;
  final bool galat;
  final List<ItemDaftar> items;
  final void Function(String id) onBuka;
  final void Function(String id) onEdit;
  final void Function(String id) onHapus;
  final VoidCallback onTambah;

  Widget _tombolAksi({
    required IconData ikon,
    required String tooltip,
    required VoidCallback aksi,
    required Color warna,
    required Color warnaLatar,
  }) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: warnaLatar,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: aksi,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 38,
            height: 38,
            child: Icon(
              ikon,
              size: 19,
              color: warna,
            ),
          ),
        ),
      ),
    );
  }

  Widget _itemDaftar(ItemDaftar item) {
    return Material(
      color: _warnaKartu,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: () => onBuka(item.id),
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 16,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _warnaGaris,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.judul.isEmpty
                          ? 'Tanpa nama jalan'
                          : item.judul,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: _warnaTeks,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_outlined,
                          size: 13,
                          color: _warnaSekunder,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            item.subjudul,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: _warnaSekunder,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

              _tombolAksi(
                ikon: Icons.edit_outlined,
                tooltip: 'Edit perhitungan',
                aksi: () => onEdit(item.id),
                warna: _warnaSekunder,
                warnaLatar: const Color(0xFFF1EAE4),
              ),
              const SizedBox(width: 7),

              _tombolAksi(
                ikon: Icons.visibility_outlined,
                tooltip: 'Lihat detail',
                aksi: () => onBuka(item.id),
                warna: _warnaUtama,
                warnaLatar: const Color(0xFFF5E7DE),
              ),
              const SizedBox(width: 7),

              _tombolAksi(
                ikon: Icons.delete_outline_rounded,
                tooltip: 'Hapus perhitungan',
                aksi: () => onHapus(item.id),
                warna: const Color(0xFFB36B5C),
                warnaLatar: const Color(0xFFF8E9E5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _isiDaftar() {
    if (memuat) {
      return const Center(
        child: CircularProgressIndicator(
          color: _warnaUtama,
          strokeWidth: 2.5,
        ),
      );
    }

    if (galat) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_outlined,
                size: 48,
                color: _warnaSekunder,
              ),
              const SizedBox(height: 14),
              const Text(
                'Data belum dapat ditampilkan',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: _warnaTeks,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                'Coba tutup lalu buka kembali aplikasi.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.5,
                  color: _warnaSekunder,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0E3D9),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Icon(
                  Icons.folder_open_outlined,
                  size: 42,
                  color: _warnaUtama,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Belum Ada Perhitungan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: _warnaTeks,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Belum ada data perhitungan jalan yang tersimpan.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: _warnaSekunder,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 25),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return _itemDaftar(items[index]);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _warnaLatar,
      appBar: AppBar(
        toolbarHeight: 68,
        backgroundColor: _warnaLatar,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 62,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Center(
            child: Material(
              color: Colors.white,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: () => Navigator.pop(context),
                customBorder: const CircleBorder(),
                child: const SizedBox(
                  width: 42,
                  height: 42,
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 17,
                    color: _warnaTeks,
                  ),
                ),
              ),
            ),
          ),
        ),
        title: const Text(
          'Daftar Perhitungan',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: _warnaTeks,
          ),
        ),
        centerTitle: false,
      ),
      body: _isiDaftar(),
    );
  }
}
