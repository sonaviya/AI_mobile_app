class ClimateModel {
  List<ClimateData>? data;

  ClimateModel({this.data});

  ClimateModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <ClimateData>[];
      json['data'].forEach((v) {
        data!.add(new ClimateData.fromJson(v));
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

class ClimateData {
  int? id;
  String? title;
  String? description;
  String? imagePath;
  String? createdAt;
  String? updatedAt;

  ClimateData(
      {this.id,
        this.title,
        this.description,
        this.imagePath,
        this.createdAt,
        this.updatedAt});

  ClimateData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    imagePath = json['image_path'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['image_path'] = this.imagePath;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
