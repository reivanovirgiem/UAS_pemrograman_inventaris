import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../helpers/storage_helper.dart';
import '../models/barang_model.dart';

class DataForm extends StatefulWidget {
  final BarangModel? barang;

  const DataForm({
    super.key,
    this.barang,
  });

  @override
  State<DataForm> createState() => _DataFormState();
}

class _DataFormState extends State<DataForm> {
  final formKey = GlobalKey<FormState>();

  final namaController = TextEditingController();

  final jumlahController = TextEditingController();

  final keteranganController = TextEditingController();

  String kategori = "Elektronik";

  String lokasi = "Lab Komputer";

  String kodeBarang = "";

  String imagePath = "";

  bool loading = false;

  bool get isEdit => widget.barang != null;

  final picker = ImagePicker();

  @override
  void initState() {
    super.initState();

    initData();
  }

  Future<void> initData() async {

    if (isEdit) {

      final b = widget.barang!;

      kodeBarang = b.kodeBarang;

      namaController.text = b.namaBarang;

      jumlahController.text = b.jumlah.toString();

      kategori = b.kategori;

      lokasi = b.lokasi;

      imagePath = b.gambar;

      keteranganController.text =
          b.keterangan;

      setState(() {});

      return;
    }

    kodeBarang =
        await StorageHelper.instance
            .generateKodeBarang();

    setState(() {});
  }

  Future<void> pilihGambar() async {

    final result = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (result == null) return;

    imagePath = result.path;

    setState(() {});
  }

  final kategoriList = [

    "Elektronik",

    "Furniture",

    "Multimedia",

    "Jaringan",

    "Peralatan Kantor",

    "Aksesoris",

  ];

  final lokasiList = [

    "Lab Komputer",

    "Perpustakaan",

    "Ruang Dosen",

    "Ruang TU",

    "Ruang Server",

    "Kelas A",

    "Kelas B",

    "Kelas C",

  ];
    Future<void> simpanBarang() async {

    if (!formKey.currentState!.validate()) {
      return;
    }

    if (imagePath.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Silakan pilih gambar barang.",
          ),
        ),
      );

      return;

    }

    setState(() {
      loading = true;
    });

    final barang = BarangModel(

      id: isEdit
          ? widget.barang!.id
          : const Uuid().v4(),

      kodeBarang: kodeBarang,

      namaBarang: namaController.text.trim(),

      kategori: kategori,

      lokasi: lokasi,

      jumlah: int.parse(
        jumlahController.text,
      ),

      gambar: imagePath,

      keterangan:
          keteranganController.text.trim(),

      createdAt: isEdit
          ? widget.barang!.createdAt
          : DateTime.now(),

    );

    if (isEdit) {

      await StorageHelper.instance
          .editBarang(barang);

    } else {

      await StorageHelper.instance
          .tambahBarang(barang);

    }

    setState(() {
      loading = false;
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(

      SnackBar(

        content: Text(

          isEdit

              ? "Data berhasil diperbarui"

              : "Data berhasil ditambahkan",

        ),

      ),

    );

    Navigator.pop(context);

  }

  @override
  void dispose() {

    namaController.dispose();

    jumlahController.dispose();

    keteranganController.dispose();

    super.dispose();

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: Text(

          isEdit

              ? "Edit Barang"

              : "Tambah Barang",

        ),

      ),

      body: SafeArea(

        child: Form(

          key: formKey,

          child: ListView(

            padding:
                const EdgeInsets.all(20),

            children: [

              GestureDetector(

                onTap: pilihGambar,

                child: Container(

                  height: 200,

                  decoration: BoxDecoration(

                    color: Colors.grey.shade900,

                    borderRadius:
                        BorderRadius.circular(18),

                  ),

                  clipBehavior: Clip.antiAlias,

                  child: imagePath.isEmpty

                      ? const Column(

                          mainAxisAlignment:
                              MainAxisAlignment.center,

                          children: [

                            Icon(
                              Icons.add_a_photo,
                              size: 60,
                            ),

                            SizedBox(height: 12),

                            Text(
                              "Pilih Gambar",
                            ),

                          ],

                        )

                      : Image.file(

                          File(imagePath),

                          fit: BoxFit.cover,

                        ),

                ),

              ),

              const SizedBox(height: 20),

              TextFormField(

                initialValue: kodeBarang,

                enabled: false,

                decoration:
                    const InputDecoration(

                  labelText:
                      "Kode Barang",

                  prefixIcon:
                      Icon(Icons.qr_code),

                ),

              ),

              const SizedBox(height: 16),
                            TextFormField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: "Nama Barang",
                  prefixIcon: Icon(Icons.inventory_2),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Nama barang wajib diisi";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: kategori,
                decoration: const InputDecoration(
                  labelText: "Kategori",
                  prefixIcon: Icon(Icons.category),
                ),
                items: kategoriList.map((e) {
                  return DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    kategori = value!;
                  });
                },
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: lokasi,
                decoration: const InputDecoration(
                  labelText: "Lokasi",
                  prefixIcon: Icon(Icons.location_on),
                ),
                items: lokasiList.map((e) {
                  return DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    lokasi = value!;
                  });
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: jumlahController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Jumlah Stok",
                  prefixIcon: Icon(Icons.numbers),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Jumlah stok wajib diisi";
                  }

                  final jumlah = int.tryParse(value);

                  if (jumlah == null) {
                    return "Harus berupa angka";
                  }

                  if (jumlah <= 0) {
                    return "Jumlah minimal 1";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: keteranganController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: "Keterangan",
                  prefixIcon: Icon(Icons.notes),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Keterangan wajib diisi";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: loading
                      ? null
                      : simpanBarang,
                  icon: loading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Icon(
                          isEdit
                              ? Icons.save
                              : Icons.add_box,
                        ),
                  label: Text(
                    loading
                        ? "Menyimpan..."
                        : isEdit
                            ? "UPDATE BARANG"
                            : "SIMPAN BARANG",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

            ],
          ),
        ),
      ),
    );
  }
}