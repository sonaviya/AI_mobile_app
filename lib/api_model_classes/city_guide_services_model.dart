class CityGuideServiceModel {
  List<CityGuideServiceData>? data;

  CityGuideServiceModel({this.data});

  CityGuideServiceModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <CityGuideServiceData>[];
      json['data'].forEach((v) {
        data!.add(new CityGuideServiceData.fromJson(v));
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

class CityGuideServiceData {
  int? id;
  String? title;
  String? keyword;
  String? category;
  String? createdAt;
  String? updatedAt;

  CityGuideServiceData(
      {this.id,
        this.title,
        this.keyword,
        this.category,
        this.createdAt,
        this.updatedAt});

  CityGuideServiceData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    keyword = json['keyword'];
    category = json['category'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['keyword'] = this.keyword;
    data['category'] = this.category;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
