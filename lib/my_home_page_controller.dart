import 'package:get/get.dart';

class MyHomePageController extends GetxController {
  static MyHomePageController get instance => Get.find();

  RxInt nb = 0.obs;
  RxString strStatus = "".obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  _assignStatus() {
    if (nb.value > 0) {
      strStatus.value = "Positive : ${nb.value}";
    } else if (nb.value == 0) {
      strStatus.value = "Zero : ${nb.value}";
    } else {
      strStatus.value = "Negative : ${nb.value}";
    }
  }

  add() {
    nb.value++;
    _assignStatus();
  }

  minus() {
    nb.value--;
    print("nb value ${nb.value}");
    _assignStatus();
  }
}
