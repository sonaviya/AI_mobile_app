class EventModel {
  final String name;
  final String image;
  final String location;
  final String date;
  final String time;
  bool isFavorite;
  final double price;
  final int followers;

  EventModel({
    required this.image,
    required this.name,
    required this.location,
    required this.date,
    required this.time,
    required this.isFavorite,
    required this.price,
    required this.followers,
  });
}
