class RecommendedActivitiesModel {
  List<RecommendedActivitiesData>? data;

  RecommendedActivitiesModel({this.data});

  RecommendedActivitiesModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <RecommendedActivitiesData>[];
      json['data'].forEach((v) {
        data!.add(new RecommendedActivitiesData.fromJson(v));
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

class RecommendedActivitiesData {
  int? id;
  String? type;
  String? title;
  String? description;
  String? imagePath;
  Climate? climate;
  String? createdAt;
  String? updatedAt;

  RecommendedActivitiesData(
      {this.id,
        this.type,
        this.title,
        this.description,
        this.imagePath,
        this.climate,
        this.createdAt,
        this.updatedAt});

  RecommendedActivitiesData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    title = json['title'];
    description = json['description'];
    imagePath = json['image_path'];
    climate =
    json['climate'] != null ? new Climate.fromJson(json['climate']) : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['type'] = this.type;
    data['title'] = this.title;
    data['description'] = this.description;
    data['image_path'] = this.imagePath;
    if (this.climate != null) {
      data['climate'] = this.climate!.toJson();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Climate {
  int? id;
  String? title;
  String? description;
  String? imagePath;
  String? createdAt;
  String? updatedAt;

  Climate(
      {this.id,
        this.title,
        this.description,
        this.imagePath,
        this.createdAt,
        this.updatedAt});

  Climate.fromJson(Map<String, dynamic> json) {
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
