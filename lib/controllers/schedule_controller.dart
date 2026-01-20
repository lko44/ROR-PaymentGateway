import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/film_model.dart';
import '../models/schedule_model.dart';
import '../repositories/film_repository.dart';
import '../repositories/schedule_repository.dart';

class ScheduleController extends GetxController {
  final repo = ScheduleRepository();
  final filmRepo = FilmRepository();

  final studioC = TextEditingController();
  DateTime? selectedTime;

  late Stream<List<Film>> films;

  final selectedFilmId = ''.obs;
  final selectedFilmTitle = ''.obs;

  @override
  void onInit() {
    films = filmRepo.getFilms();
    super.onInit();
  }

  Stream<List<Schedule>> byFilm(String filmId) {
    return repo.getByFilm(filmId);
  }

  void pickTime(DateTime time) {
    selectedTime = time;
  }

  Future<void> add(String filmId, BuildContext ctx) async {
    if (selectedTime == null) {
      Get.snackbar("Error", "Pilih tanggal dan jam terlebih dahulu");
      return;
    }

    if (studioC.text.isEmpty) {
      Get.snackbar("Error", "Pilih studio terlebih dahulu");
      return;
    }

    try {
      await repo.addSchedule(
        Schedule(
          id: '',
          filmId: filmId,
          time: selectedTime!,
          studio: studioC.text,
        ),
      );

      clearForm();
      Navigator.pop(ctx);
      Get.snackbar("Sukses", "Jadwal berhasil ditambahkan");
    } catch (e) {
      Get.snackbar("Error", "Gagal menambahkan jadwal: $e");
    }
  }

  // 🔥 GANTI NAMA
  Future<void> updateSchedule(Schedule s, BuildContext ctx) async {
    await repo.updateSchedule(
      Schedule(
        id: s.id,
        filmId: s.filmId,
        time: selectedTime ?? s.time,
        studio: studioC.text,
      ),
    );

    clearForm();
    Navigator.pop(ctx);
  }

  Future<void> delete(String id) async {
    await repo.deleteSchedule(id);
  }

  void clearForm() {
    studioC.clear();
    selectedTime = null;
    selectedFilmId.value = '';
    selectedFilmTitle.value = '';
  }
}
