import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:latihan1_11pplg1/bindings/film_binding.dart';
import 'package:latihan1_11pplg1/bindings/schedule_binding.dart';
import 'package:latihan1_11pplg1/pages/add_film_page.dart';
import 'package:latihan1_11pplg1/pages/add_schedule_page.dart';
import 'package:latihan1_11pplg1/pages/film_page.dart';

import 'package:latihan1_11pplg1/pages/test_schedule_page.dart';
import 'package:latihan1_11pplg1/routes/routes.dart';
import 'package:latihan1_11pplg1/pages/bayar_page.dart';
import 'package:latihan1_11pplg1/bindings/bayar_binding.dart';
import 'package:latihan1_11pplg1/bindings/payment_binding.dart';


class AppPages {
  //list / Array yang isinys kumpulan pages/ui kita
  static final pages = [
    GetPage(name: AppRoutes.film, page: () => TestFilmPage()),
    GetPage(
      name: AppRoutes.addFilm,
      page: () => AddFilmPage(),
      binding: FilmBinding(),
    ),
    GetPage(
      name: AppRoutes.schedule,
      page: () => TestSchedulePage(
        filmId: Get.parameters['filmId'] ?? 'fallbackFilmId',
        filmTitle: Get.parameters['filmTitle'] ?? 'Fallback Film',
      ),
      binding: ScheduleBinding(),
    ),
    GetPage(
      name: AppRoutes.addSchedule,
      page: () => AddSchedulePage(filmId: '', filmTitle: '',),
      binding: ScheduleBinding(),
    ),
    GetPage(
      name: AppRoutes.bayarpage,
      page: () => BayarPage(),
      // binding: BayarBinding(),
    ),
  ];
}
