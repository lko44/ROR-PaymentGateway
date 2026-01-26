import 'package:get/get.dart';
import 'package:latihan1_11pplg1/controllers/film_controller.dart';
import 'package:latihan1_11pplg1/controllers/bayar_controller.dart';

class BayarBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<BayarController>(()=>BayarController());
  }
}
