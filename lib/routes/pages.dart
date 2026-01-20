import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:latihan1_11pplg1/controllers/film_controller.dart';
import 'package:latihan1_11pplg1/pages/add_film_page.dart';
import 'package:latihan1_11pplg1/pages/film_page.dart';
import 'package:latihan1_11pplg1/routes/routes.dart';

class AppPages {
  //list / Array yang isinys kumpulan pages/ui kita
  static final pages = [
    GetPage(name: AppRoutes.film, page: () => TestFilmPage()),
    GetPage(name: AppRoutes.addFilm, page: () => AddFilmPage(controller: FilmController(),)),
  ];
}
