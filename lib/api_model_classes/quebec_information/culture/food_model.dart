class FoodModel {
  List<FoodData>? data;

  FoodModel({this.data});

  FoodModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <FoodData>[];
      json['data'].forEach((v) {
        data!.add(new FoodData.fromJson(v));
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

class FoodData {
  int? id;
  String? title;
  Null? latitude;
  Null? longitude;
  String? description;
  String? imagePath;
  String? createdAt;
  String? updatedAt;

  FoodData(
      {this.id,
        this.title,
        this.latitude,
        this.longitude,
        this.description,
        this.imagePath,
        this.createdAt,
        this.updatedAt});

  FoodData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    description = json['description'];
    imagePath = json['image_path'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['description'] = this.description;
    data['image_path'] = this.imagePath;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
