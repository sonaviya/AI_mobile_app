class CultureQuizDetailModel {
  String? msg;
  bool? status;
  CultureQuizDetailData? data;

  CultureQuizDetailModel({this.msg, this.status, this.data});

  CultureQuizDetailModel.fromJson(Map<String, dynamic> json) {
    msg = json['msg'];
    status = json['status'];
    data = json['data'] != null ? new CultureQuizDetailData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['msg'] = this.msg;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class CultureQuizDetailData {
  int? id;
  String? title;
  String? description;
  String? featuredImage;
  String? createdAt;
  String? updatedAt;
  Overview? overview;
  List<Questions>? questions;

  CultureQuizDetailData(
      {this.id,
        this.title,
        this.description,
        this.featuredImage,
        this.createdAt,
        this.updatedAt,
        this.overview,
        this.questions});

  CultureQuizDetailData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    featuredImage = json['featured_image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    overview = json['overview'] != null
        ? new Overview.fromJson(json['overview'])
        : null;
    if (json['questions'] != null) {
      questions = <Questions>[];
      json['questions'].forEach((v) {
        questions!.add(new Questions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['featured_image'] = this.featuredImage;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.overview != null) {
      data['overview'] = this.overview!.toJson();
    }
    if (this.questions != null) {
      data['questions'] = this.questions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Overview {
  int? id;
  int? cultureQuizId;
  String? titleQuestion;
  String? featuredImage;
  String? description;
  String? createdAt;
  String? updatedAt;
  List<Labels>? labels;

  Overview(
      {this.id,
        this.cultureQuizId,
        this.titleQuestion,
        this.featuredImage,
        this.description,
        this.createdAt,
        this.updatedAt,
        this.labels});

  Overview.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    cultureQuizId = json['culture_quiz_id'];
    titleQuestion = json['title_question'];
    featuredImage = json['featured_image'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['labels'] != null) {
      labels = <Labels>[];
      json['labels'].forEach((v) {
        labels!.add(new Labels.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['culture_quiz_id'] = this.cultureQuizId;
    data['title_question'] = this.titleQuestion;
    data['featured_image'] = this.featuredImage;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.labels != null) {
      data['labels'] = this.labels!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Labels {
  int? id;
  int? cultureOverviewId;
  String? label;
  String? labelImage;
  String? createdAt;
  String? updatedAt;

  Labels(
      {this.id,
        this.cultureOverviewId,
        this.label,
        this.labelImage,
        this.createdAt,
        this.updatedAt});

  Labels.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    cultureOverviewId = json['culture_overview_id'];
    label = json['label'];
    labelImage = json['label_image'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['culture_overview_id'] = this.cultureOverviewId;
    data['label'] = this.label;
    data['label_image'] = this.labelImage;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Questions {
  int? id;
  String? featuredImage;
  int? cultureQuizId;
  String? questionText;
  String? questionType;
  String? createdAt;
  String? updatedAt;
  List<Options>? options;

  Questions(
      {this.id,
        this.featuredImage,
        this.cultureQuizId,
        this.questionText,
        this.questionType,
        this.createdAt,
        this.updatedAt,
        this.options});

  Questions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    featuredImage = json['featured_image'];
    cultureQuizId = json['culture_quiz_id'];
    questionText = json['question_text'];
    questionType = json['question_type'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['options'] != null) {
      options = <Options>[];
      json['options'].forEach((v) {
        options!.add(new Options.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['featured_image'] = this.featuredImage;
    data['culture_quiz_id'] = this.cultureQuizId;
    data['question_text'] = this.questionText;
    data['question_type'] = this.questionType;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    if (this.options != null) {
      data['options'] = this.options!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Options {
  int? id;
  String? answerText;
  int? isCorrect;
  int? questionId;

  Options({this.id, this.answerText, this.isCorrect, this.questionId});

  Options.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    answerText = json['answer_text'];
    isCorrect = json['is_correct'];
    questionId = json['question_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['answer_text'] = this.answerText;
    data['is_correct'] = this.isCorrect;
    data['question_id'] = this.questionId;
    return data;
  }
}
