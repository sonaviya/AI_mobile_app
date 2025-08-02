// To parse this JSON data, do
//
//     final loginmodel = loginmodelFromJson(jsonString);

import 'dart:convert';

Loginmodel loginmodelFromJson(String str) => Loginmodel.fromJson(json.decode(str));

String loginmodelToJson(Loginmodel data) => json.encode(data.toJson());

class Loginmodel {
  bool? success;
  String? msg;
  Token? token;
  int? status;

  Loginmodel({
    this.success,
    this.msg,
    this.token,
    this.status,
  });

  factory Loginmodel.fromJson(Map<String, dynamic> json) => Loginmodel(
    success: json["success"],
    msg: json["msg"],
    token: json["token"] == null ? null : Token.fromJson(json["token"]),
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "msg": msg,
    "token": token?.toJson(),
    "status": status,
  };
}

class Token {
  Headers? headers;
  Original? original;
  dynamic exception;

  Token({
    this.headers,
    this.original,
    this.exception,
  });

  factory Token.fromJson(Map<String, dynamic> json) => Token(
    headers: json["headers"] == null ? null : Headers.fromJson(json["headers"]),
    original: json["original"] == null ? null : Original.fromJson(json["original"]),
    exception: json["exception"],
  );

  Map<String, dynamic> toJson() => {
    "headers": headers?.toJson(),
    "original": original?.toJson(),
    "exception": exception,
  };
}

class Headers {
  Headers();

  factory Headers.fromJson(Map<String, dynamic> json) => Headers(
  );

  Map<String, dynamic> toJson() => {
  };
}

class Original {
  String? accessToken;
  String? tokenType;
  int? expiresIn;

  Original({
    this.accessToken,
    this.tokenType,
    this.expiresIn,
  });

  factory Original.fromJson(Map<String, dynamic> json) => Original(
    accessToken: json["access_token"],
    tokenType: json["token_type"],
    expiresIn: json["expires_in"],
  );

  Map<String, dynamic> toJson() => {
    "access_token": accessToken,
    "token_type": tokenType,
    "expires_in": expiresIn,
  };
}
