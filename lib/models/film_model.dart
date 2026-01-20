class Film {
  final String id;
  final String title;
  final String posterUrl;
  final int duration;

  Film({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.duration,
  });

  factory Film.fromFirestore(String id, Map<String, dynamic> data) {
    return Film(
      id: id,
      title: data['title'],
      posterUrl: data['posterUrl'],
      duration: data['duration'],
    );
  }
}
