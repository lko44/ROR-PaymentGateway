import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/film_model.dart';
import '../repositories/film_repository.dart';

class FilmController extends GetxController {
  final FilmRepository _repo = FilmRepository();

  // INPUT CONTROLLER
  final titleC = TextEditingController();
  final durationC = TextEditingController();
  final posterC = TextEditingController();
  final descriptionC = TextEditingController();
  final authorC = TextEditingController();
  final priceC = TextEditingController();

  // ✅ GANTI STREAM MENJADI RxList
  var films = <Film>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFilms(); // load film saat controller inisialisasi
  }

  // ================= LOAD FILM =================
  void loadFilms() async {
    final list = await _repo.getFilmsOnce(); // ambil data dari repo
    films.value = list;
  }

  // ================= ADD FILM =================
  void addFilm(BuildContext context) async {
    if (titleC.text.isEmpty ||
        durationC.text.isEmpty ||
        posterC.text.isEmpty ||
        descriptionC.text.isEmpty ||
        authorC.text.isEmpty ||
        priceC.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Semua field harus diisi!",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (int.tryParse(durationC.text) == null ||
        int.tryParse(priceC.text) == null) {
      Get.snackbar(
        "Error",
        "Durasi dan harga harus berupa angka!",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final newFilm = Film(
      id: '', // id bisa generate di repo
      title: titleC.text,
      posterUrl: posterC.text,
      duration: int.parse(durationC.text),
      description: descriptionC.text,
      author: authorC.text,
      price: int.parse(priceC.text),
    );

    await _repo.addFilm(newFilm);

    films.add(newFilm); // ✅ update RxList langsung
    clearForm();
    Navigator.pop(context);
  }

  // ================= DELETE =================
  void deleteFilm(Film film) {
    Get.defaultDialog(
      title: "Hapus",
      middleText: "Apakah kamu yakin ingin menghapus film \"${film.title}\"?",
      textCancel: "Tidak",
      textConfirm: "Ya",
      confirmTextColor: Colors.white,
      onConfirm: () async {
        Get.back();
        await _repo.deleteFilm(film.id);
        films.remove(film); // ✅ update RxList langsung
        Get.snackbar(
          "Sukses",
          "Film berhasil dihapus",
          snackPosition: SnackPosition.BOTTOM,
        );
      },
    );
  }

  // ================= EDIT =================
  void fillForEdit(Film film) {
    titleC.text = film.title;
    durationC.text = film.duration.toString();
    posterC.text = film.posterUrl;
    descriptionC.text = film.description;
    authorC.text = film.author;
    priceC.text = film.price.toString();
  }

  void updateFilm(BuildContext context, String filmId) async {
    final updatedFilm = Film(
      id: filmId,
      title: titleC.text,
      posterUrl: posterC.text,
      duration: int.parse(durationC.text),
      description: descriptionC.text,
      author: authorC.text,
      price: int.parse(priceC.text),
    );

    await _repo.updateFilm(updatedFilm);

    // update RxList
    final index = films.indexWhere((f) => f.id == filmId);
    if (index != -1) films[index] = updatedFilm;

    clearForm();
    Navigator.pop(context);
  }

  // ================= UTIL =================
  void clearForm() {
    titleC.clear();
    durationC.clear();
    posterC.clear();
    descriptionC.clear();
    authorC.clear();
    priceC.clear();
  }

  @override
  void onClose() {
    titleC.dispose();
    durationC.dispose();
    posterC.dispose();
    descriptionC.dispose();
    authorC.dispose();
    priceC.dispose();
    super.onClose();
  }
}
