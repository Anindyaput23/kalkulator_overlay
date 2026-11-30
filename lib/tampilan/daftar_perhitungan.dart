import 'package:flutter/material.dart';

/// Satu item daftar, sudah berupa teks.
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

  Widget _isiDaftar(BuildContext context) {
    if (memuat) {
      return const Center(child: CircularProgressIndicator());
    }
    if (galat) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Data tidak dapat dibaca. Tutup lalu buka ulang aplikasi.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    if (items.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Belum ada perhitungan. Tekan Tambah Perhitungan.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = items[index];
        return ListTile(
          title: Text(item.judul),
          subtitle: Text(item.subjudul),
          onTap: () => onBuka(item.id),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: 'Edit',
                onPressed: () => onEdit(item.id),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Hapus',
                onPressed: () => onHapus(item.id),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Perhitungan')),
      body: _isiDaftar(context),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onTambah,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Perhitungan'),
      ),
    );
  }
}
