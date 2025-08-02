class UsefulLinkModel {
  List<UsefulLinkData>? data;

  UsefulLinkModel({this.data});

  UsefulLinkModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <UsefulLinkData>[];
      json['data'].forEach((v) {
        data!.add(new UsefulLinkData.fromJson(v));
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

class UsefulLinkData {
  int? id;
  String? title;
  String? link;
  String? createdAt;
  String? updatedAt;

  UsefulLinkData({this.id, this.title, this.link, this.createdAt, this.updatedAt});

  UsefulLinkData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    link = json['link'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['link'] = this.link;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
