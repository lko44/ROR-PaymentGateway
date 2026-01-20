import 'package:cloud_firestore/cloud_firestore.dart';

class Schedule {
  final String id;
  final String filmId;
  final String studio;
  final DateTime time;

  Schedule({
    required this.id,
    required this.filmId,
    required this.studio,
    required this.time,
  });

  factory Schedule.fromMap(String id, Map<String, dynamic> data) {
    print("Mapping Firestore data: id=$id, data=$data");
    return Schedule(
      id: id,
      filmId: data['filmId'],
      studio: data['studio'],
      time: (data['time'] as Timestamp).toDate(), // ⬅️ INI KUNCI
    );
  }

  Map<String, dynamic> toMap() {
    return {'filmId': filmId, 'studio': studio, 'time': time};
  }

  factory Schedule.fromJson(String id, Map<String, dynamic> json) =>
      Schedule(id: id, filmId: json['filmId'], time: json['time'], studio: '');

  Map<String, dynamic> toJson() => {'filmId': filmId, 'time': time};
}
