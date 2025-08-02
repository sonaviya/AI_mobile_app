class LegalQuizModel {
  String? msg;
  bool? status;
  List<LegalQuizData>? data;

  LegalQuizModel({this.msg, this.status, this.data});

  LegalQuizModel.fromJson(Map<String, dynamic> json) {
    msg = json['msg'];
    status = json['status'];
    if (json['data'] != null) {
      data = <LegalQuizData>[];
      json['data'].forEach((v) {
        data!.add(new LegalQuizData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['msg'] = this.msg;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LegalQuizData {
  int? id;
  String? img;
  String? title;
  String? type;
  String? description;
  String? createdAt;
  String? updatedAt;
  String? imagePath;
  List<LegalAspectQuizList>? legalAspectQuiz;

  LegalQuizData(
      {this.id,
        this.img,
        this.title,
        this.type,
        this.description,
        this.createdAt,
        this.updatedAt,
        this.imagePath,
        this.legalAspectQuiz});

  LegalQuizData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    img = json['img'];
    title = json['title'];
    type = json['type'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    imagePath = json['image_path'];
    if (json['legal_aspect_quiz'] != null) {
      legalAspectQuiz = <LegalAspectQuizList>[];
      json['legal_aspect_quiz'].forEach((v) {
        legalAspectQuiz!.add(new LegalAspectQuizList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['img'] = this.img;
    data['title'] = this.title;
    data['type'] = this.type;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['image_path'] = this.imagePath;
    if (this.legalAspectQuiz != null) {
      data['legal_aspect_quiz'] =
          this.legalAspectQuiz!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LegalAspectQuizList {
  int? id;
  int? quebecLegalAspectId;
  String? featuredImage;
  String? title;
  String? description;
  String? createdAt;
  String? updatedAt;
  Null? quizOverviews;

  LegalAspectQuizList(
      {this.id,
        this.quebecLegalAspectId,
        this.featuredImage,
        this.title,
        this.description,
        this.createdAt,
        this.updatedAt,
        this.quizOverviews});

  LegalAspectQuizList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    quebecLegalAspectId = json['quebec_legal_aspect_id'];
    featuredImage = json['featured_image'];
    title = json['title'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    quizOverviews = json['quiz_overviews'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['quebec_legal_aspect_id'] = this.quebecLegalAspectId;
    data['featured_image'] = this.featuredImage;
    data['title'] = this.title;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['quiz_overviews'] = this.quizOverviews;
    return data;
  }
}
