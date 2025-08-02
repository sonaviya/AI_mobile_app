class CurrentTrendsModel {
  bool? status;
  int? statusCode;
  String? message;
  List<CurrentTrendsData>? data;

  CurrentTrendsModel({this.status, this.statusCode, this.message, this.data});

  CurrentTrendsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusCode = json['status_code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CurrentTrendsData>[];
      json['data'].forEach((v) {
        data!.add(new CurrentTrendsData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['status_code'] = this.statusCode;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CurrentTrendsData {
  int? id;
  String? title;
  String? category;
  String? imagePath;

  CurrentTrendsData({this.id, this.title, this.category, this.imagePath});

  CurrentTrendsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    category = json['category'];
    imagePath = json['image_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['category'] = this.category;
    data['image_path'] = this.imagePath;
    return data;
  }
}
