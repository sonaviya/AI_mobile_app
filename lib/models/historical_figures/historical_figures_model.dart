class HistoricalFigure {
  final String name;
  final String born;
  final String died;
  final String imageUrl;
  final String description;

  HistoricalFigure({
    required this.name,
    required this.born,
    required this.died,
    required this.imageUrl,
    required this.description,
  });

  // Method to create a HistoricalFigure from a map
  factory HistoricalFigure.fromMap(Map<String, dynamic> map) {
    return HistoricalFigure(
      name: map['name'],
      born: map['born'],
      died: map['died'],
      imageUrl: map['imageUrl'],
      description: map['description'],
    );
  }

  // Method to convert HistoricalFigure to a map (for saving to database or similar)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'born': born,
      'died': died,
      'imageUrl': imageUrl,
      'description': description,
    };
  }
}
