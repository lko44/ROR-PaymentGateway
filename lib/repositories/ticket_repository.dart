import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/ticket_model.dart';

class TicketRepository {
  final _col =
      FirebaseFirestore.instance.collection('tickets');

  Future<void> addTicket(Ticket t) {
    return _col.add(t.toMap());
  }

  Future<void> updateStatus(String id, String status) {
    return _col.doc(id).update({'status': status});
  }

  Stream<List<Ticket>> getByUser(String userId) {
    return _col
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => Ticket.fromMap(d.id, d.data()))
            .toList());
  }
}
