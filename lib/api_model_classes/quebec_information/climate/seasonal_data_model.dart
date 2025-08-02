class SeasonalDataModel {
  SeasonalData? data;
  String? message; // Added message variable

  SeasonalDataModel({this.data, this.message});

  SeasonalDataModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? SeasonalData.fromJson(json['data']) : null;
    message = json['message']; // Parse message from JSON
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message; // Add message to JSON
    return data;
  }
}

class SeasonalData {
  int? id;
  String? title;
  String? durationFrom;
  String? durationTo;
  String? description;
  Climate? climate;
  String? createdAt;
  String? updatedAt;
  String? message; // Added message variable

  SeasonalData(
      {this.id,
        this.title,
        this.durationFrom,
        this.durationTo,
        this.description,
        this.climate,
        this.createdAt,
        this.updatedAt,
        this.message});

  SeasonalData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    durationFrom = json['duration_from'];
    durationTo = json['duration_to'];
    description = json['description'];
    climate = json['climate'] != null ? Climate.fromJson(json['climate']) : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    message = json['message']; // Parse message from JSON
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['duration_from'] = this.durationFrom;
    data['duration_to'] = this.durationTo;
    data['description'] = this.description;
    if (this.climate != null) {
      data['climate'] = this.climate!.toJson();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['message'] = this.message; // Add message to JSON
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
  String? message; // Added message variable

  Climate(
      {this.id,
        this.title,
        this.description,
        this.imagePath,
        this.createdAt,
        this.updatedAt,
        this.message});

  Climate.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    imagePath = json['image_path'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    message = json['message']; // Parse message from JSON
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['image_path'] = this.imagePath;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['message'] = this.message; // Add message to JSON
    return data;
  }
}
