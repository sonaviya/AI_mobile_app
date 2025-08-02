class LegalQuizDetailModel {
  String? msg;
  bool? status;
  List<LegalQuizDetailData>? data;

  LegalQuizDetailModel({this.msg, this.status, this.data});

  LegalQuizDetailModel.fromJson(Map<String, dynamic> json) {
    msg = json['msg'];
    status = json['status'];
    if (json['data'] != null) {
      data = <LegalQuizDetailData>[];
      json['data'].forEach((v) {
        data!.add(new LegalQuizDetailData.fromJson(v));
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

class LegalQuizDetailData {
  int? id;
  int? legalAspectQuizCategoriesId;
  String? featuredImage;
  String? questionText;
  String? questionType;
  String? createdAt;
  String? updatedAt;
  List<Getoptions>? getoptions;

  LegalQuizDetailData(
      {this.id,
        this.legalAspectQuizCategoriesId,
        this.featuredImage,
        this.questionText,
        this.questionType,
        this.createdAt,
        this.updatedAt,
        this.getoptions});

  LegalQuizDetailData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    legalAspectQuizCategoriesId = json['legal_aspect_quiz_categories_id'];
    featuredImage = json['featured_image'];
    questionText = json['question_text'];
    questionType = json['question_type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['getoptions'] != null) {
      getoptions = <Getoptions>[];
      json['getoptions'].forEach((v) {
        getoptions!.add(new Getoptions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['legal_aspect_quiz_categories_id'] = this.legalAspectQuizCategoriesId;
    data['featured_image'] = this.featuredImage;
    data['question_text'] = this.questionText;
    data['question_type'] = this.questionType;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.getoptions != null) {
      data['getoptions'] = this.getoptions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Getoptions {
  int? id;
  int? legalAspectQuestionsId;
  String? answerText;
  int? isCorrect;
  String? createdAt;
  String? updatedAt;

  Getoptions(
      {this.id,
        this.legalAspectQuestionsId,
        this.answerText,
        this.isCorrect,
        this.createdAt,
        this.updatedAt});

  Getoptions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    legalAspectQuestionsId = json['legal_aspect_questions_id'];
    answerText = json['answer_text'];
    isCorrect = json['is_correct'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['legal_aspect_questions_id'] = this.legalAspectQuestionsId;
    data['answer_text'] = this.answerText;
    data['is_correct'] = this.isCorrect;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
