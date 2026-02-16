import 'package:get/get.dart';
import 'package:project/view/home/home.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    Future.delayed(Duration(seconds: 2), () {
      Get.offAll(Home());
      // يفسسخلي ليكرون لي قبلها😂😂
    });
    // TODO: go to next screen
    super.onInit();
  }
}
