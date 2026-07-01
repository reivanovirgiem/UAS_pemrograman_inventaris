import 'package:flutter/material.dart';

import '../helpers/storage_helper.dart';
import '../models/barang_model.dart';
import '../widgets/item_image.dart';
import '../widgets/warning_dialog.dart';
import 'data_form.dart';

class DetailPage extends StatefulWidget {
  final BarangModel barang;

  const DetailPage({
    super.key,
    required this.barang,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late BarangModel barang;

  @override
  void initState() {
    super.initState();
    barang = widget.barang;
  }

  Future<void> editBarang() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DataForm(
          barang: barang,
        ),
      ),
    );

    if (result == true && mounted) {
      Navigator.pop(context, true);
    }
  }

  Future<void> hapusBarang() async {
    final result = await showWarningDialog(
      context,
      title: "Hapus Barang",
      message:
          "Apakah Anda yakin ingin menghapus barang ini?",
    );

    if (!result) return;

    await StorageHelper.instance
        .hapusBarang(barang.id);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Barang berhasil dihapus",
        ),
      ),
    );

    Navigator.pop(context, true);
  }

  Widget infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              Colors.blue.withOpacity(.15),
          child: Icon(
            icon,
            color: Colors.blue,
          ),
        ),
        title: Text(title),
        subtitle: Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail Barang",
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [

          ItemImage(
            imagePath: barang.gambar,
            width: double.infinity,
            height: 220,
          ),

          const SizedBox(height: 20),

          Text(
            barang.namaBarang,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            barang.kodeBarang,
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 25),

          infoCard(
            icon: Icons.category,
            title: "Kategori",
            value: barang.kategori,
          ),

          infoCard(
            icon: Icons.location_on,
            title: "Lokasi",
            value: barang.lokasi,
          ),

          infoCard(
            icon: Icons.inventory_2,
            title: "Jumlah Stok",
            value: "${barang.jumlah} Unit",
          ), 
                    Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  const Row(
                    children: [
                      Icon(Icons.notes),
                      SizedBox(width: 8),
                      Text(
                        "Keterangan",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Text(
                    barang.keterangan,
                    style: const TextStyle(
                      height: 1.5,
                    ),
                  ),

                ],
              ),
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            height: 55,
            child: ElevatedButton.icon(
              onPressed: editBarang,
              icon: const Icon(Icons.edit),
              label: const Text(
                "EDIT BARANG",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            height: 55,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: hapusBarang,
              icon: const Icon(Icons.delete),
              label: const Text(
                "HAPUS BARANG",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

        ],
      ),
    );
  }
}