import 'package:get/get.dart';

class MyHomePageController extends GetxController {
  static MyHomePageController get instance => Get.find();

  RxInt nb = 0.obs;
  RxString strStatus = "".obs;

  @override
  void onInit() {
    super.onInit();
    _assignStatus();
  }

  void _assignStatus() {
    if (nb.value > 0) {
      strStatus.value = "Positive : ${nb.value}";
    } else if (nb.value == 0) {
      strStatus.value = "Zero : ${nb.value}";
    } else {
      strStatus.value = "Negative : ${nb.value}";
    }
  }

  void add() {
    nb.value++;
    _assignStatus();
  }

  void minus() {
    nb.value--;
    _assignStatus();
  }
}
