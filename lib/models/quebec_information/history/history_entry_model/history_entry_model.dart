class HistoryEntry {
  final String title;
  final String description;

  HistoryEntry({required this.title, required this.description});

  // Factory method to create HistoryEntry from a map
  factory HistoryEntry.fromMap(Map<String, String> map) {
    return HistoryEntry(
      title: map['title'] ?? '',
      description: map['description'] ?? '',
    );
  }

  // Method to convert HistoryEntry to a map
  Map<String, String> toMap() {
    return {
      'title': title,
      'description': description,
    };
  }
}
