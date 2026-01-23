import 'package:flutter/material.dart';
import '../models/film_model.dart';
import '../repositories/film_repository.dart';

class FilmController {
  final FilmRepository _repo = FilmRepository();

  // INPUT CONTROLLER
  final titleC = TextEditingController();
  final durationC = TextEditingController();
  final posterC = TextEditingController();
  final descriptionC = TextEditingController(); // ✅ TAMBAH
  final authorC = TextEditingController(); // ✅ TAMBAH
  final priceC = TextEditingController(); // ✅ TAMBAH
  

  Stream<List<Film>> get films => _repo.getFilms();

  // ================= ADD FILM =================
  void addFilm(BuildContext context) {
    _repo.addFilm(
      Film(
        id: '',
        title: titleC.text,
        posterUrl: posterC.text,
        duration: int.parse(durationC.text),
        description: descriptionC.text, // ✅
        author: authorC.text, // ✅
        price: int.parse(priceC.text), // ✅
      ),
    );

    clearForm();
    Navigator.pop(context);
  }

  // ================= DELETE =================
  void deleteFilm(String id) {
    _repo.deleteFilm(id);
  }

  // ================= EDIT =================
  void fillForEdit(Film film) {
    titleC.text = film.title;
    durationC.text = film.duration.toString();
    posterC.text = film.posterUrl;
    descriptionC.text = film.description; // ✅
    authorC.text = film.author; // ✅
    priceC.text = film.price.toString(); // ✅
  }

  void updateFilm(BuildContext context, String filmId) {
    _repo.updateFilm(
      Film(
        id: filmId,
        title: titleC.text,
        posterUrl: posterC.text,
        duration: int.parse(durationC.text),
        description: descriptionC.text, // ✅
        author: authorC.text, // ✅
        price: int.parse(priceC.text), // ✅
      ),
    );

    clearForm();
    Navigator.pop(context);
  }

  // ================= UTIL =================
  void clearForm() {
    titleC.clear();
    durationC.clear();
    posterC.clear();
    descriptionC.clear(); // ✅
    authorC.clear(); // ✅
    priceC.clear(); // ✅
  }

  void dispose() {
    titleC.dispose();
    durationC.dispose();
    posterC.dispose();
    descriptionC.dispose(); // ✅
    authorC.dispose(); // ✅
    priceC.dispose(); // ✅
  }
}
