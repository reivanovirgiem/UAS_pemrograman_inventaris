import 'dart:convert';

class UserModel {
  final String id;
  final String nama;
  final String email;
  final String password;

  UserModel({
    required this.id,
    required this.nama,
    required this.email,
    required this.password,
  });

  UserModel copyWith({
    String? id,
    String? nama,
    String? email,
    String? password,
  }) {
    return UserModel(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "nama": nama,
      "email": email,
      "password": password,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map["id"] ?? "",
      nama: map["nama"] ?? "",
      email: map["email"] ?? "",
      password: map["password"] ?? "",
    );
  }

  String toJson() => jsonEncode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(jsonDecode(source));
}