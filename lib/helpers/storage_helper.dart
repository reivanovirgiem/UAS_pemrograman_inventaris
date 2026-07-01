import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/barang_model.dart';
import '../models/user_model.dart';

class StorageHelper {
  StorageHelper._();

  static final StorageHelper instance = StorageHelper._();

  static const String _userKey = "users";
  static const String _loginKey = "login_user";

  Future<SharedPreferences> get _prefs async =>
      SharedPreferences.getInstance();

  //==================================================
  // USER
  //==================================================

  Future<List<UserModel>> getUsers() async {
    final prefs = await _prefs;

    final json = prefs.getString(_userKey);

    if (json == null || json.isEmpty) {
      return [];
    }

    final List data = jsonDecode(json);

    return data
        .map((e) => UserModel.fromMap(e))
        .toList();
  }

  Future<void> saveUsers(
      List<UserModel> users) async {
    final prefs = await _prefs;

    await prefs.setString(
      _userKey,
      jsonEncode(
        users.map((e) => e.toMap()).toList(),
      ),
    );
  }

  Future<bool> register({
    required String nama,
    required String email,
    required String password,
  }) async {
    final users = await getUsers();

    final sudahAda = users.any(
      (e) =>
          e.email.toLowerCase() ==
          email.toLowerCase(),
    );

    if (sudahAda) {
      return false;
    }

    users.add(
      UserModel(
        id: DateTime.now()
            .millisecondsSinceEpoch
            .toString(),
        nama: nama,
        email: email,
        password: password,
      ),
    );

    await saveUsers(users);

    return true;
  }

  Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    final users = await getUsers();

    try {
      final user = users.firstWhere(
        (e) =>
            e.email.toLowerCase() ==
                email.toLowerCase() &&
            e.password == password,
      );

      final prefs = await _prefs;

      await prefs.setString(
        _loginKey,
        user.toJson(),
      );

      return user;
    } catch (_) {
      return null;
    }
  }

  Future<UserModel?> currentUser() async {
    final prefs = await _prefs;

    final json = prefs.getString(
      _loginKey,
    );

    if (json == null) {
      return null;
    }

    return UserModel.fromJson(json);
  }

  Future<void> logout() async {
    final prefs = await _prefs;

    await prefs.remove(_loginKey);
  }

  //==================================================
  // BARANG
  //==================================================

  Future<String> _barangKey() async {
    final user = await currentUser();

    return "barang_${user?.email}";
  }

  Future<List<BarangModel>> getBarang() async {
    final prefs = await _prefs;

    final key = await _barangKey();

    final json = prefs.getString(key);

    if (json == null || json.isEmpty) {
      return [];
    }

    final List data = jsonDecode(json);

    return data
        .map((e) => BarangModel.fromMap(e))
        .toList();
  }

  Future<void> saveBarang(
      List<BarangModel> barang) async {
    final prefs = await _prefs;

    final key = await _barangKey();

    await prefs.setString(
      key,
      jsonEncode(
        barang
            .map((e) => e.toMap())
            .toList(),
      ),
    );
  }

  Future<void> tambahBarang(
      BarangModel barang) async {
    final list = await getBarang();

    list.add(barang);

    await saveBarang(list);
  }

  Future<void> editBarang(
      BarangModel barang) async {
    final list = await getBarang();

    final index = list.indexWhere(
      (e) => e.id == barang.id,
    );

    if (index != -1) {
      list[index] = barang;
    }

    await saveBarang(list);
  }

  Future<void> hapusBarang(
      String id) async {
    final list = await getBarang();

    list.removeWhere(
      (e) => e.id == id,
    );

    await saveBarang(list);
  }
    Future<List<BarangModel>> searchBarang(
    String keyword,
  ) async {
    final list = await getBarang();

    if (keyword.trim().isEmpty) {
      return list;
    }

    final key = keyword.toLowerCase();

    return list.where((barang) {
      return barang.namaBarang
              .toLowerCase()
              .contains(key) ||
          barang.kodeBarang
              .toLowerCase()
              .contains(key) ||
          barang.kategori
              .toLowerCase()
              .contains(key) ||
          barang.lokasi
              .toLowerCase()
              .contains(key);
    }).toList();
  }

  Future<String> generateKodeBarang() async {
    final list = await getBarang();

    if (list.isEmpty) {
      return "BRG-001";
    }

    int nomorTerbesar = 0;

    for (final barang in list) {
      try {
        final nomor = int.parse(
          barang.kodeBarang
              .replaceAll("BRG-", "")
              .trim(),
        );

        if (nomor > nomorTerbesar) {
          nomorTerbesar = nomor;
        }
      } catch (_) {}
    }

    nomorTerbesar++;

    return "BRG-${nomorTerbesar.toString().padLeft(3, '0')}";
  }

  Future<int> totalBarang() async {
    final list = await getBarang();
    return list.length;
  }

  Future<int> totalKategori() async {
    final list = await getBarang();

    return list
        .map((e) => e.kategori)
        .toSet()
        .length;
  }

  Future<int> totalStok() async {
    final list = await getBarang();

    int total = 0;

    for (final barang in list) {
      total += barang.jumlah;
    }

    return total;
  }

  Future<int> stokMenipis() async {
    final list = await getBarang();

    return list
        .where((e) => e.jumlah <= 5)
        .length;
  }

  Future<List<BarangModel>> barangTerbaru() async {
    final list = await getBarang();

    list.sort(
      (a, b) => b.createdAt.compareTo(a.createdAt),
    );

    return list;
  }

  Future<void> resetSemuaData() async {
    final prefs = await _prefs;

    final key = await _barangKey();

    await prefs.remove(key);
  }
}