import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/schedule_model.dart';

class ScheduleRepository {
  final _col =
      FirebaseFirestore.instance.collection('schedules');

Stream<List<Schedule>> getByFilm(String filmId) {
  debugPrint("QUERY filmId: $filmId");

  return _col
      .where('filmId', isEqualTo: filmId)
      .orderBy('time')
      .snapshots()
      .map(
        (snap) {
          print("Raw Firestore data for filmId=$filmId: ");
          for (var doc in snap.docs) {
            print("Document ID: \\${doc.id}, Data: \\${doc.data()}");
          }
          final schedules = snap.docs
              .map((d) => Schedule.fromMap(d.id, d.data()))
              .toList();
          print("Mapped schedules for filmId=$filmId: $schedules");
          return schedules;
        },
      );
}


  Future<void> addSchedule(Schedule s) {
    return _col.add(s.toMap());
  }

  Future<void> updateSchedule(Schedule s) {
    return _col.doc(s.id).update(s.toMap());
  }

  Future<void> deleteSchedule(String id) {
    return _col.doc(id).delete();
  }
}
