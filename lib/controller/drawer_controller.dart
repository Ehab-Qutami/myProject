import 'package:get/get.dart';

import '../utils/local_storage/local_storage.dart';

class MyDrawerController extends GetxController {
  String username = "";
  String gate = "";
  String place = "";
  bool scanByCamera = false;
  bool directCheck = false;
  bool isQuestionMode = false;
  int actionEntry = 0;

  @override
  void onInit() {
    Get.lazyPut(() => LocalStorage());
    Get.find<LocalStorage>().fetchConfig().then((_) {
      final localStorage = Get.find<LocalStorage>();
      gate = localStorage.gate ?? "";
      place = localStorage.place ?? "";
      directCheck = localStorage.directCheck;
      isQuestionMode = localStorage.isQuestionMode;
      scanByCamera = localStorage.scanByCamera;
      actionEntry = localStorage.actionEntry ?? 0;
      update();
    });

    Get.find<LocalStorage>().fetchUsername().then((value) {
      username = value;
      update();
    });

    super.onInit();
  }
}
