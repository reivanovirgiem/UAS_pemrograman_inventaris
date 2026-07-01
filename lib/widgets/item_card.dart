import 'dart:io';

import 'package:flutter/material.dart';

import '../models/barang_model.dart';

class ItemCard extends StatelessWidget {
  final BarangModel barang;

  const ItemCard({
    super.key,
    required this.barang,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [

            Container(
              width: 85,
              height: 85,
              decoration: BoxDecoration(
                color: Colors.grey.shade800,
                borderRadius:
                    BorderRadius.circular(15),
              ),
              clipBehavior: Clip.antiAlias,
              child: barang.gambar.isEmpty

                  ? const Icon(
                      Icons.image,
                      size: 40,
                    )

                  : Image.file(
                      File(barang.gambar),
                      fit: BoxFit.cover,
                    ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  Text(
                    barang.namaBarang,
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    barang.kodeBarang,
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [

                      const Icon(
                        Icons.category,
                        size: 16,
                        color: Colors.grey,
                      ),

                      const SizedBox(width: 4),

                      Expanded(
                        child: Text(
                          barang.kategori,
                          overflow:
                              TextOverflow
                                  .ellipsis,
                        ),
                      ),

                    ],
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [

                      const Icon(
                        Icons.location_on,
                        size: 16,
                        color: Colors.grey,
                      ),

                      const SizedBox(width: 4),

                      Expanded(
                        child: Text(
                          barang.lokasi,
                          overflow:
                              TextOverflow
                                  .ellipsis,
                        ),
                      ),

                    ],
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue
                          .withOpacity(.15),
                      borderRadius:
                          BorderRadius.circular(
                              10),
                    ),
                    child: Text(
                      "Stok : ${barang.jumlah} Unit",
                      style: const TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(width: 10),

            const Icon(
              Icons.chevron_right,
              size: 30,
            ),

          ],
        ),
      ),
    );
  }
}