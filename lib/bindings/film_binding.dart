import 'package:get/get.dart';
import 'package:latihan1_11pplg1/controllers/film_controller.dart';

class FilmBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<FilmController>(()=>FilmController());
  }
}