import 'dart:convert';

class BarangModel {
  final String id;
  final String kodeBarang;
  final String namaBarang;
  final String kategori;
  final String lokasi;
  final int jumlah;
  final String gambar;
  final String keterangan;
  final DateTime createdAt;

  BarangModel({
    required this.id,
    required this.kodeBarang,
    required this.namaBarang,
    required this.kategori,
    required this.lokasi,
    required this.jumlah,
    required this.gambar,
    required this.keterangan,
    required this.createdAt,
  });

  BarangModel copyWith({
    String? id,
    String? kodeBarang,
    String? namaBarang,
    String? kategori,
    String? lokasi,
    int? jumlah,
    String? gambar,
    String? keterangan,
    DateTime? createdAt,
  }) {
    return BarangModel(
      id: id ?? this.id,
      kodeBarang: kodeBarang ?? this.kodeBarang,
      namaBarang: namaBarang ?? this.namaBarang,
      kategori: kategori ?? this.kategori,
      lokasi: lokasi ?? this.lokasi,
      jumlah: jumlah ?? this.jumlah,
      gambar: gambar ?? this.gambar,
      keterangan: keterangan ?? this.keterangan,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'kodeBarang': kodeBarang,
      'namaBarang': namaBarang,
      'kategori': kategori,
      'lokasi': lokasi,
      'jumlah': jumlah,
      'gambar': gambar,
      'keterangan': keterangan,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory BarangModel.fromMap(Map<String, dynamic> map) {
    return BarangModel(
      id: map['id'] ?? '',
      kodeBarang: map['kodeBarang'] ?? '',
      namaBarang: map['namaBarang'] ?? '',
      kategori: map['kategori'] ?? '',
      lokasi: map['lokasi'] ?? '',
      jumlah: map['jumlah'] ?? 0,
      gambar: map['gambar'] ?? '',
      keterangan: map['keterangan'] ?? '',
      createdAt: DateTime.parse(
        map['createdAt'] ??
            DateTime.now().toIso8601String(),
      ),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory BarangModel.fromJson(String source) =>
      BarangModel.fromMap(jsonDecode(source));
}