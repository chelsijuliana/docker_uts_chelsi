// To parse this JSON data, do
//
//     final modelGetKlinik = modelGetKlinikFromJson(jsonString);

import 'dart:convert';

ModelGetKlinik modelGetKlinikFromJson(String str) => ModelGetKlinik.fromJson(json.decode(str));

String modelGetKlinikToJson(ModelGetKlinik data) => json.encode(data.toJson());

class ModelGetKlinik {
  bool success;
  List<Datum> data;

  ModelGetKlinik({
    required this.success,
    required this.data,
  });

  factory ModelGetKlinik.fromJson(Map<String, dynamic> json) => ModelGetKlinik(
    success: json["success"],
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  String id;
  String name;
  String role;
  String phone;
  String email;
  String department;

  Datum({
    required this.id,
    required this.name,
    required this.role,
    required this.phone,
    required this.email,
    required this.department,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    name: json["name"],
    role: json["role"],
    phone: json["phone"],
    email: json["email"],
    department: json["department"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "role": role,
    "phone": phone,
    "email": email,
    "department": department,
  };
}
