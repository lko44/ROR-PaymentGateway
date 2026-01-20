import 'package:flutter/material.dart';
import '../models/film_model.dart';
import '../repositories/film_repository.dart';

class FilmController {
  
  final FilmRepository _repo = FilmRepository();

  // INPUT CONTROLLER
  final titleC = TextEditingController();
  final durationC = TextEditingController();
  final posterC = TextEditingController();

  Stream<List<Film>> get films => _repo.getFilms();

  void addFilm(BuildContext context) {
    _repo.addFilm(
      Film(
        id: '',
        title: titleC.text,
        posterUrl: posterC.text,
        duration: int.parse(durationC.text),
      ),
    );

    titleC.clear();
    durationC.clear();
    posterC.clear();

    Navigator.pop(context);
  }

  void deleteFilm(String id) {
    _repo.deleteFilm(id);
  }

  void dispose() {
    titleC.dispose();
    durationC.dispose();
    posterC.dispose();
  }

  void fillForEdit(Film film) {
    titleC.text = film.title;
    durationC.text = film.duration.toString();
    posterC.text = film.posterUrl;
  }

  void updateFilm(BuildContext context, String filmId) {
    _repo.updateFilm(
      Film(
        id: filmId,
        title: titleC.text,
        posterUrl: posterC.text,
        duration: int.parse(durationC.text),
      ),
    );

    titleC.clear();
    durationC.clear();
    posterC.clear();

    Navigator.pop(context);
  }

  void clearForm() {
    titleC.clear();
    durationC.clear();
    posterC.clear();
  }
}
