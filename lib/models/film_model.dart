class Film {
  final String id;
  final String title;
  final String posterUrl;
  final int duration;
  final String description;
  final String author;
  final int price;

  Film({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.duration,
    required this.description,
    required this.author,
    required this.price,
  });

  factory Film.fromFirestore(String id, Map<String, dynamic> data) {
    return Film(
      id: id,
      title: data['title'] ?? '',
      posterUrl: data['posterUrl'] ?? '',
      duration: data['duration'] ?? 0,
      description: data['description'] ?? '',
      author: data['author'] ?? '',
      price: data['price'] ?? 0,
    );
  }
}
