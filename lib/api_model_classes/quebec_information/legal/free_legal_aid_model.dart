class FreeLegalAidModel {
  List<FreeLegalAidData>? data;

  FreeLegalAidModel({this.data});

  FreeLegalAidModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <FreeLegalAidData>[];
      json['data'].forEach((v) {
        data!.add(new FreeLegalAidData.fromJson(v));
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

class FreeLegalAidData {
  int? id;
  String? title;
  String? email;
  String? phoneNo;
  String? address;
  String? imagePath;
  LegalAspect? legalAspect;
  City? city;
  String? createdAt;
  String? updatedAt;

  FreeLegalAidData(
      {this.id,
        this.title,
        this.email,
        this.phoneNo,
        this.address,
        this.imagePath,
        this.legalAspect,
        this.city,
        this.createdAt,
        this.updatedAt});

  FreeLegalAidData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    email = json['email'];
    phoneNo = json['phone_no'];
    address = json['address'];
    imagePath = json['image_path'];
    legalAspect = json['legal_aspect'] != null
        ? new LegalAspect.fromJson(json['legal_aspect'])
        : null;
    city = json['city'] != null ? new City.fromJson(json['city']) : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['email'] = this.email;
    data['phone_no'] = this.phoneNo;
    data['address'] = this.address;
    data['image_path'] = this.imagePath;
    if (this.legalAspect != null) {
      data['legal_aspect'] = this.legalAspect!.toJson();
    }
    if (this.city != null) {
      data['city'] = this.city!.toJson();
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

class City {
  int? id;
  String? name;
  String? createdAt;
  String? updatedAt;

  City({this.id, this.name, this.createdAt, this.updatedAt});

  City.fromJson(Map<String, dynamic> json) {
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
