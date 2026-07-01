import 'package:flutter/material.dart';

import '../helpers/storage_helper.dart';
import '../models/barang_model.dart';
import '../widgets/item_card.dart';
import 'data_form.dart';
import 'detail_page.dart';

class DataPage extends StatefulWidget {
  const DataPage({super.key});

  @override
  State<DataPage> createState() => _DataPageState();
}

class _DataPageState extends State<DataPage> {

  final searchController = TextEditingController();

  List<BarangModel> listBarang = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();

    loadBarang();

    searchController.addListener(() {
      searchBarang();
    });
  }

  Future<void> loadBarang() async {

    final data =
        await StorageHelper.instance.getBarang();

    setState(() {

      listBarang = data;

      loading = false;

    });

  }

  Future<void> searchBarang() async {

    final data =
        await StorageHelper.instance.searchBarang(
      searchController.text,
    );

    setState(() {

      listBarang = data;

    });

  }

  Future<void> tambahBarang() async {

    await Navigator.push(

      context,

      MaterialPageRoute(

        builder: (_) => const DataForm(),

      ),

    );

    loadBarang();

  }

  Future<void> detailBarang(
      BarangModel barang) async {

    await Navigator.push(

      context,

      MaterialPageRoute(

        builder: (_) => DetailPage(
          barang: barang,
        ),

      ),

    );

    loadBarang();

  }

  @override
  void dispose() {

    searchController.dispose();

    super.dispose();

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Data Inventaris",
        ),

      ),

      floatingActionButton:
          FloatingActionButton.extended(

        onPressed: tambahBarang,

        icon: const Icon(Icons.add),

        label: const Text("Tambah"),

      ),

      body: Column(

        children: [

          Padding(

            padding: const EdgeInsets.all(16),

            child: TextField(

              controller: searchController,

              decoration: InputDecoration(

                hintText:
                    "Cari barang...",

                prefixIcon: const Icon(
                  Icons.search,
                ),

                suffixIcon:
                    searchController.text.isEmpty

                        ? null

                        : IconButton(

                            onPressed: () {

                              searchController.clear();

                            },

                            icon: const Icon(
                              Icons.close,
                            ),

                          ),

              ),

            ),

          ),

          Expanded(
                        child: loading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : listBarang.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: const [

                            Icon(
                              Icons.inventory_2_outlined,
                              size: 80,
                              color: Colors.grey,
                            ),

                            SizedBox(height: 15),

                            Text(
                              "Belum ada data barang",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 6),

                            Text(
                              "Tekan tombol Tambah untuk menambahkan inventaris.",
                              textAlign: TextAlign.center,
                            ),

                          ],
                        ),
                      )
                    : RefreshIndicator(

                        onRefresh: loadBarang,

                        child: ListView.builder(

                          padding:
                              const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: 90,
                          ),

                          itemCount:
                              listBarang.length,

                          itemBuilder:
                              (context, index) {

                            final barang =
                                listBarang[index];

                            return Padding(

                              padding:
                                  const EdgeInsets.only(
                                bottom: 12,
                              ),

                              child: InkWell(

                                borderRadius:
                                    BorderRadius.circular(
                                        18),

                                onTap: () {

                                  detailBarang(
                                    barang,
                                  );

                                },

                                child: ItemCard(
                                  barang: barang,
                                ),

                              ),

                            );

                          },

                        ),

                      ),

          ),

        ],

      ),

    );

  }

}