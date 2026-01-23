import 'package:cloud_firestore/cloud_firestore.dart';

class Ticket {
  final String id;
  final String filmId;
  final String scheduleId;
  final String userId;
  final String status;
  final DateTime createdAt;

  Ticket({
    required this.id,
    required this.filmId,
    required this.scheduleId,
    required this.userId,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'filmId': filmId,
        'scheduleId': scheduleId,
        'userId': userId,
        'status': status,
        'createdAt': Timestamp.fromDate(createdAt),
      };

  factory Ticket.fromMap(String id, Map<String, dynamic> map) {
    return Ticket(
      id: id,
      filmId: map['filmId'],
      scheduleId: map['scheduleId'],
      userId: map['userId'],
      status: map['status'],
      createdAt: map['createdAt'].toDate(),
    );
  }
}
