import 'package:get/get.dart';
import 'package:latihan1_11pplg1/controllers/schedule_controller.dart';

class ScheduleBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<ScheduleController>(()=>ScheduleController());
  }
}