import 'package:get/get.dart';
import '../view/screens/login_screen.dart';

class SplashController extends GetxController {
  
  @override
  void onInit() {
    super.onInit();
    _startApp();
  }

  void _startApp() {
    Future.delayed(const Duration(seconds: 3), () {
      Get.offAll(const LoginScreen());
    });
  }
}
