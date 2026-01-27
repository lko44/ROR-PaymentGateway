import 'package:get/get.dart';
import 'package:latihan1_11pplg1/pages/navbar_page.dart';
import 'package:latihan1_11pplg1/routes/routes.dart';
import 'package:latihan1_11pplg1/pages/film_page.dart';
import 'package:latihan1_11pplg1/pages/add_film_page.dart';
import 'package:latihan1_11pplg1/pages/test_schedule_page.dart';
import 'package:latihan1_11pplg1/pages/add_schedule_page.dart';
import 'package:latihan1_11pplg1/pages/bayar_page.dart';
import 'package:latihan1_11pplg1/pages/profile_page.dart'; // Nanti kita buat file ini
import 'package:latihan1_11pplg1/bindings/film_binding.dart';
import 'package:latihan1_11pplg1/bindings/schedule_binding.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.film, 
      page: () => TestFilmPage(),
      binding: FilmBinding(), // Pastikan binding controller terpasang
    ),
    GetPage(name: AppRoutes.addFilm, page: () => AddFilmPage()),
    GetPage(
      name: AppRoutes.schedule,
      page: () => TestSchedulePage(
        filmId: Get.parameters['filmId'] ?? '',
        filmTitle: Get.parameters['filmTitle'] ?? '',
      ),
      binding: ScheduleBinding(),
    ),
    GetPage(
      name: AppRoutes.addSchedule,
      page: () => AddSchedulePage(filmId: '', filmTitle: ''),
      binding: ScheduleBinding(),
    ),
    GetPage(
      name: AppRoutes.navbar,
      page: () => NavbarPage(),
    ),
    GetPage(name: AppRoutes.bayarpage, page: () => BayarPage()),
    GetPage(name: AppRoutes.profile, page: () => const ProfilePage()),
  ];
}