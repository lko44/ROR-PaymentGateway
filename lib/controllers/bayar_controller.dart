import 'package:get/get.dart';
import 'package:latihan1_11pplg1/provider/midtran_provider.dart';
import 'package:latihan1_11pplg1/service/payment_service.dart';

class BayarController extends GetxController {
  final MidtransProvider _midtransProvider = MidtransProvider();
  final PaymentService _paymentService = PaymentService();

  var isPaying = false.obs;

  Future<void> checkout({
    required String title,
    required int amount,
  }) async {
    try {
      isPaying.value = true;

      final snapToken = await _midtransProvider.fetchSnapToken(
        title: title,
        amount: amount,
      );

      if (snapToken == null) {
        Get.snackbar("Error", "Gagal mendapatkan Snap Token");
        return;
      }

      await _paymentService.startPayment(snapToken);
    } catch (e) {
      Get.snackbar("Payment Error", e.toString());
    } finally {
      isPaying.value = false;
    }
  }
}