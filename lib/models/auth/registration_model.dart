// To parse this JSON data, do
//
//     final registrationModel = registrationModelFromJson(jsonString);

import 'dart:convert';

RegistrationModel registrationModelFromJson(String str) => RegistrationModel.fromJson(json.decode(str));

String registrationModelToJson(RegistrationModel data) => json.encode(data.toJson());

class RegistrationModel {
  bool? success;
  String? msg;
  int? status;

  RegistrationModel({
    this.success,
    this.msg,
    this.status,
  });

  factory RegistrationModel.fromJson(Map<String, dynamic> json) => RegistrationModel(
    success: json["success"],
    msg: json["msg"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "msg": msg,
    "status": status,
  };
}
