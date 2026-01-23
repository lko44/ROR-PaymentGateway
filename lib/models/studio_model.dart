class Studio {
  final String id;
  final String name;
  final int capacity;

  Studio({
    required this.id,
    required this.name,
    required this.capacity,
  });

  Map<String, dynamic> toMap() => {
        'name': name,
        'capacity': capacity,
      };

  factory Studio.fromMap(String id, Map<String, dynamic> map) {
    return Studio(
      id: id,
      name: map['name'],
      capacity: map['capacity'],
    );
  }
}
