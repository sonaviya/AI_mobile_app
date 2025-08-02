class JobInsightModel {
  bool? status;
  String? msg;
  List<JobInsightData>? data;

  JobInsightModel({this.status, this.msg, this.data});

  JobInsightModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];
    if (json['data'] != null) {
      data = <JobInsightData>[];
      json['data'].forEach((v) {
        data!.add(new JobInsightData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['msg'] = this.msg;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class JobInsightData {
  int? id;
  String? title;
  String? mediaUrl;
  String? description;
  String? createdAt;
  String? updatedAt;

  JobInsightData(
      {this.id,
        this.title,
        this.mediaUrl,
        this.description,
        this.createdAt,
        this.updatedAt});

  JobInsightData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    mediaUrl = json['media_url'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['media_url'] = this.mediaUrl;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
