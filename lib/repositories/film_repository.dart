import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:latihan1_11pplg1/models/film_model.dart';

class FilmRepository {
  final _ref = FirebaseFirestore.instance.collection('films');

  // ================= STREAM =================
  Stream<List<Film>> getFilms() {
    return _ref.snapshots().map(
      (snapshot) => snapshot.docs
          .map(
            (doc) => Film.fromFirestore(doc.id, doc.data()),
          )
          .toList(),
    );
  }

  // ================= FETCH ONCE =================
  Future<List<Film>> getFilmsOnce() async {
    final snapshot = await _ref.get();
    return snapshot.docs
        .map((doc) => Film.fromFirestore(doc.id, doc.data()))
        .toList();
  }

  // ================= ADD =================
  Future<void> addFilm(Film film) {
    return _ref.add({
      'title': film.title,
      'posterUrl': film.posterUrl,
      'duration': film.duration,
      'description': film.description,
      'author': film.author,
      'price': film.price,
    });
  }

  // ================= DELETE =================
  Future<void> deleteFilm(String id) {
    return _ref.doc(id).delete();
  }

  // ================= UPDATE =================
  Future<void> updateFilm(Film film) {
    return _ref.doc(film.id).update({
      'title': film.title,
      'posterUrl': film.posterUrl,
      'duration': film.duration,
      'description': film.description,
      'author': film.author,
      'price': film.price,
    });
  }
}
