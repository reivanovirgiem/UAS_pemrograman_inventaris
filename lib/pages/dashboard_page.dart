import 'package:flutter/material.dart';

import '../helpers/storage_helper.dart';
import '../models/user_model.dart';
import 'data_page.dart';
import 'login_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  UserModel? user;

  int totalBarang = 0;
  int totalKategori = 0;
  int totalStok = 0;

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {

    user = await StorageHelper.instance.currentUser();

    totalBarang =
        await StorageHelper.instance.totalBarang();

    totalKategori =
        await StorageHelper.instance.totalKategori();

    totalStok =
        await StorageHelper.instance.totalStok();

    setState(() {
      loading = false;
    });

  }

  Future<void> logout() async {

    await StorageHelper.instance.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(

      context,

      MaterialPageRoute(

        builder: (_) => const LoginPage(),

      ),

      (route) => false,

    );

  }

  Widget summaryCard({

    required IconData icon,

    required String title,

    required String value,

  }) {

    return Expanded(

      child: Card(

        child: Padding(

          padding: const EdgeInsets.all(18),

          child: Column(

            children: [

              Icon(

                icon,

                color: Colors.blue,

                size: 35,

              ),

              const SizedBox(height: 10),

              Text(

                value,

                style: const TextStyle(

                  fontSize: 24,

                  fontWeight: FontWeight.bold,

                ),

              ),

              const SizedBox(height: 5),

              Text(title),

            ],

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
          "InventoryKU",
        ),

        actions: [

          IconButton(

            onPressed: logout,

            icon: const Icon(
              Icons.logout,
            ),

          ),

        ],

      ),

      floatingActionButton:
          FloatingActionButton(

        child: const Icon(Icons.inventory),

        onPressed: () async {

          await Navigator.push(

            context,

            MaterialPageRoute(

              builder: (_) =>
                  const DataPage(),

            ),

          );

          loadData();

        },

      ),

      body: loading

          ? const Center(

              child:
                  CircularProgressIndicator(),

            )

          : RefreshIndicator(

              onRefresh: loadData,

              child: ListView(

                padding:
                    const EdgeInsets.all(20),

                children: [

                  Card(

                    child: Padding(

                      padding:
                          const EdgeInsets.all(20),

                      child: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          const Text(

                            "Selamat Datang 👋",

                            style: TextStyle(

                              fontSize: 18,

                            ),

                          ),

                          const SizedBox(height: 8),

                          Text(

                            user?.nama ?? "",

                            style: const TextStyle(

                              fontSize: 26,

                              fontWeight:
                                  FontWeight.bold,

                            ),

                          ),

                          const SizedBox(height: 6),

                          const Text(

                            "Sistem Inventaris Barang Kampus",

                          ),

                        ],

                      ),

                    ),

                  ),

                  const SizedBox(height: 18),
                                    Row(

                    children: [

                      summaryCard(

                        icon: Icons.inventory_2,

                        title: "Barang",

                        value: "$totalBarang",

                      ),

                      const SizedBox(width: 12),

                      summaryCard(

                        icon: Icons.category,

                        title: "Kategori",

                        value: "$totalKategori",

                      ),

                    ],

                  ),

                  const SizedBox(height: 12),

                  Card(

                    child: ListTile(

                      leading: const CircleAvatar(

                        child: Icon(
                          Icons.layers,
                        ),

                      ),

                      title: const Text(
                        "Total Stok",
                      ),

                      subtitle: const Text(
                        "Jumlah seluruh inventaris",
                      ),

                      trailing: Text(

                        "$totalStok",

                        style: const TextStyle(

                          fontSize: 24,

                          fontWeight: FontWeight.bold,

                        ),

                      ),

                    ),

                  ),

                  const SizedBox(height: 20),

                  Card(

                    child: ListTile(

                      leading: const CircleAvatar(

                        child: Icon(
                          Icons.inventory_2_outlined,
                        ),

                      ),

                      title: const Text(

                        "Kelola Inventaris",

                        style: TextStyle(

                          fontWeight: FontWeight.bold,

                        ),

                      ),

                      subtitle: const Text(

                        "Tambah, Edit, Hapus dan Cari Barang",

                      ),

                      trailing: const Icon(

                        Icons.arrow_forward_ios,

                        size: 18,

                      ),

                      onTap: () async {

                        await Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) =>
                                const DataPage(),

                          ),

                        );

                        loadData();

                      },

                    ),

                  ),

                  const SizedBox(height: 20),

                  Card(

                    child: Padding(

                      padding: const EdgeInsets.all(20),

                      child: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: const [

                          Text(

                            "Tentang InventoryKU",

                            style: TextStyle(

                              fontWeight:
                                  FontWeight.bold,

                              fontSize: 18,

                            ),

                          ),

                          SizedBox(height: 10),

                          Text(

                            "InventoryKU merupakan aplikasi inventaris barang kampus yang berjalan secara offline menggunakan SharedPreferences sebagai media penyimpanan data.",

                          ),

                        ],

                      ),

                    ),

                  ),

                ],

              ),

            ),

    );

  }

}