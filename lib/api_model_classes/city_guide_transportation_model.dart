class CityGuideTransportationModel {
  List<CityGuideTransportationData>? data;

  CityGuideTransportationModel({this.data});

  CityGuideTransportationModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <CityGuideTransportationData>[];
      json['data'].forEach((v) {
        data!.add(new CityGuideTransportationData.fromJson(v));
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

class CityGuideTransportationData {
  int? id;
  String? title;
  String? type;
  String? contactNo;
  String? imagePath;
  String? fromPrice;
  String? toPrice;
  Null? price;
  String? websiteUrl;
  String? location;
  String? description;
  City? city;
  String? createdAt;
  String? updatedAt;

  CityGuideTransportationData(
      {this.id,
        this.title,
        this.type,
        this.contactNo,
        this.imagePath,
        this.fromPrice,
        this.toPrice,
        this.price,
        this.websiteUrl,
        this.location,
        this.description,
        this.city,
        this.createdAt,
        this.updatedAt});

  CityGuideTransportationData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    type = json['type'];
    contactNo = json['contact_no'];
    imagePath = json['image_path'];
    fromPrice = json['from_price'];
    toPrice = json['to_price'];
    price = json['price'];
    websiteUrl = json['website_url'];
    location = json['location'];
    description = json['description'];
    city = json['city'] != null ? new City.fromJson(json['city']) : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['type'] = this.type;
    data['contact_no'] = this.contactNo;
    data['image_path'] = this.imagePath;
    data['from_price'] = this.fromPrice;
    data['to_price'] = this.toPrice;
    data['price'] = this.price;
    data['website_url'] = this.websiteUrl;
    data['location'] = this.location;
    data['description'] = this.description;
    if (this.city != null) {
      data['city'] = this.city!.toJson();
    }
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
