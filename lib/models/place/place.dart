import 'package:ir_mobile_app/models/review/review_model.dart';

class PlaceModel {
  final String name;
  final String type;
  final String icon;
  final String address;
  final String phone;
  final double rating;
  final List<ReviewModel> reviews;
  final List<String> images;
  final String time;
  final List<String> keywords;

  PlaceModel({
    required this.name,
    required this.icon,
    required this.type,
    required this.address,
    required this.phone,
    required this.rating,
    required this.reviews,
    required this.images,
    required this.time,
    required this.keywords,
  });
}
