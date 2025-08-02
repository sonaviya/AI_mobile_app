class FAQModel {
  List<FAQData>? data;

  FAQModel({this.data});

  FAQModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <FAQData>[];
      json['data'].forEach((v) {
        data!.add(new FAQData.fromJson(v));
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

class FAQData {
  int? id;
  String? title;
  String? description;
  LegalAspect? legalAspect;
  String? createdAt;
  String? updatedAt;

  FAQData(
      {this.id,
        this.title,
        this.description,
        this.legalAspect,
        this.createdAt,
        this.updatedAt});

  FAQData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    legalAspect = json['legal_aspect'] != null
        ? new LegalAspect.fromJson(json['legal_aspect'])
        : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    if (this.legalAspect != null) {
      data['legal_aspect'] = this.legalAspect!.toJson();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class LegalAspect {
  int? id;
  String? title;
  String? type;
  String? description;
  String? imagePath;
  String? createdAt;
  String? updatedAt;

  LegalAspect(
      {this.id,
        this.title,
        this.type,
        this.description,
        this.imagePath,
        this.createdAt,
        this.updatedAt});

  LegalAspect.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    type = json['type'];
    description = json['description'];
    imagePath = json['image_path'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['type'] = this.type;
    data['description'] = this.description;
    data['image_path'] = this.imagePath;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
