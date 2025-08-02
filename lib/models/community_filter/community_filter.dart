class CommunityFilterModel {
  final String image;
  final String title;
  final String address;
  final List<String> phone;
  final String website;
  final String distance;

  CommunityFilterModel({
    required this.image,
    required this.address,
    required this.website,
    required this.phone,
    required this.title,
    required this.distance,
  });
}
