
import 'package:flutter/material.dart';

const Color _warnaLatar = Color(0xFFFAF6F1);
const Color _warnaUtama = Color(0xFF9B5D43);
const Color _warnaTeks = Color(0xFF342A25);
const Color _warnaSekunder = Color(0xFF81746D);
const Color _warnaGaris = Color(0xFFE9DED5);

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
    Color warna = _warnaSekunder,
  }) {
    return IconButton(
      onPressed: aksi,
      tooltip: tooltip,
      icon: Icon(ikon, size: 22),
      color: warna,
      splashRadius: 22,
    );
  }

  Widget _itemDaftar(ItemDaftar item) {
    return InkWell(
      onTap: () => onBuka(item.id),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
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
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: _warnaTeks,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.subjudul,
                    style: const TextStyle(
                      fontSize: 14,
                      color: _warnaSekunder,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _tombolAksi(
              ikon: Icons.edit_outlined,
              tooltip: 'Edit perhitungan',
              aksi: () => onEdit(item.id),
            ),
            _tombolAksi(
              ikon: Icons.delete_outline,
              tooltip: 'Hapus perhitungan',
              aksi: () => onHapus(item.id),
              warna: const Color(0xFFB36B5C),
            ),
          ],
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
                  fontWeight: FontWeight.w600,
                  color: _warnaTeks,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Coba tutup lalu buka kembali aplikasi.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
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
                  borderRadius: BorderRadius.circular(28),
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
                'Mulai buat perhitungan baru untuk '
                'mengelola data jalan.',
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
      padding: const EdgeInsets.only(bottom: 110),
      itemCount: items.length,
      separatorBuilder: (_, _) => const Divider(
        height: 1,
        thickness: 1,
        indent: 20,
        endIndent: 20,
        color: _warnaGaris,
      ),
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
        backgroundColor: _warnaLatar,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
          color: _warnaTeks,
          tooltip: 'Kembali',
        ),
        title: const Text(
          'Daftar Perhitungan',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w700,
            color: _warnaTeks,
          ),
        ),
        centerTitle: false,
      ),
      body: _isiDaftar(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onTambah,
        backgroundColor: _warnaUtama,
        foregroundColor: Colors.white,
        elevation: 5,
        icon: const Icon(Icons.add, size: 23),
        label: const Text(
          'Tambah Perhitungan',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.endFloat,
    );
  }
}
