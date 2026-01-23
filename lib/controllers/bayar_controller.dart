import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../models/film_model.dart';

class BayarController extends GetxController {
  late Film film;

  void setFilm(Film data) {
    film = data;
  }

  void bayar(BuildContext context) {
  
    Get.snackbar(
      "Pembayaran",
      "Pembayaran film ${film.title} berhasil",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );

    
  }
}
