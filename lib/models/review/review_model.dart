class ReviewModel {
  final int id;
  final String userImage;
  final String username;
  final String date;
  final String comments;
  final num rating;
  final List<String> gallery;

  ReviewModel({
    required this.id,
    required this.comments,
    required this.date,
    required this.userImage,
    required this.username,
    required this.rating,
    required this.gallery,
  });
}
