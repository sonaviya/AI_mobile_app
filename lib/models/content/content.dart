class Content {
  final String title;
  final String description;
  final String imagePath;
  final String? image;
  final String? routePath;
  final String? date;

  Content({
    required this.description,
    required this.imagePath,
    this.routePath,
    this.image,
    this.date,
    required this.title,
  });
}
