class QuebecCitiesModel {
  bool? error;
  String? msg;
  List<String>? data;

  QuebecCitiesModel({this.error, this.msg, this.data});

  QuebecCitiesModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    msg = json['msg'];
    data = json['data'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    data['msg'] = this.msg;
    data['data'] = this.data;
    return data;
  }
}

class CanadaCityModel {
  bool? error;
  String? msg;
  List<String>? data;

  CanadaCityModel({this.error, this.msg, this.data});

  CanadaCityModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    msg = json['msg'];
    data = json['data'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    data['msg'] = this.msg;
    data['data'] = this.data;
    return data;
  }
}
