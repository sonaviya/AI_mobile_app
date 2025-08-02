import '../../../view/quebec_information/views/legal_aspect/faqs/faqs_view.dart';
import '../../../view/quebec_information/views/legal_aspect/free_legal_aid/free_legal_aid_view.dart';
import '../../../view/quebec_information/views/legal_aspect/key_to_navigating_quebec/key_to_navigating_quebec.dart';
import '../../../view/quebec_information/views/legal_aspect/quiz/legal_aspect_quiz.dart';
import '../../../view/quebec_information/views/legal_aspect/useful_links/useful_links_view.dart';

class LegalAspectDataModel {
  List<LegalAspectData>? data;

  LegalAspectDataModel({this.data});

  LegalAspectDataModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <LegalAspectData>[];
      json['data'].forEach((v) {
        data!.add(LegalAspectData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LegalAspectData {
  int? id;
  String? title;
  String? type;
  String? description;
  String? imagePath;
  String? createdAt;
  String? updatedAt;
  String? routePath; // Added routePath field

  LegalAspectData({
    this.id,
    this.title,
    this.type,
    this.description,
    this.imagePath,
    this.createdAt,
    this.updatedAt,
    this.routePath,
  });

  LegalAspectData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    type = json['type'];
    description = json['description'];
    imagePath = json['image_path'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    routePath = _getRouteForType(json['type']); // Automatically map routePath based on type
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['title'] = this.title;
    data['type'] = this.type;
    data['description'] = this.description;
    data['image_path'] = this.imagePath;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['route_path'] = this.routePath; // Include routePath in JSON
    return data;
  }

  // Helper function to map type to routePath
  static String? _getRouteForType(String? type) {
    switch (type) {
      case 'key_navigation':
        return KeyToNavigatingQuebec.route;
      case 'faq':
        return FaqsView.route;
      case 'useful_links':
        return UsefulLinksView.route;
      case 'legal_aid':
        return FreeLegalAidView.route;
      case 'quiz':
        return LegalAspectQuiz.route;
      default:
        return null;
    }
  }
}
