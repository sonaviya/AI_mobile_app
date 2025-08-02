class CitiesModel {
  List<CitiesModelData>? data;

  CitiesModel({this.data});

  CitiesModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <CitiesModelData>[];
      json['data'].forEach((v) {
        data!.add(new CitiesModelData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CitiesModelData {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;

  CitiesModelData({this.id, this.name, this.createdAt, this.updatedAt});

  CitiesModelData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
