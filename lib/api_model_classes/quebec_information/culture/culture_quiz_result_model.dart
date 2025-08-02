class CultureQuizResultModel {
  String? message;
  CultureQuizResultData? data;

  CultureQuizResultModel({this.message, this.data});

  CultureQuizResultModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? new CultureQuizResultData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class CultureQuizResultData {
  int? userId;
  String? cultureQuizId;
  String? totalQuestions;
  String? correctAnswers;
  String? updatedAt;
  String? createdAt;
  int? id;

  CultureQuizResultData(
      {this.userId,
        this.cultureQuizId,
        this.totalQuestions,
        this.correctAnswers,
        this.updatedAt,
        this.createdAt,
        this.id});

  CultureQuizResultData.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    cultureQuizId = json['culture_quiz_id'];
    totalQuestions = json['total_questions'];
    correctAnswers = json['correct_answers'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_id'] = this.userId;
    data['culture_quiz_id'] = this.cultureQuizId;
    data['total_questions'] = this.totalQuestions;
    data['correct_answers'] = this.correctAnswers;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['id'] = this.id;
    return data;
  }
}
