
import 'package:get/get.dart';
import '../model/zones_model.dart';

import '../repository/app_repository.dart';

class ZonesController extends GetxController{
List<Zone>? zonesList = [];

fetchZones() async {
  await AppRepository().getAllZones().then((value) {
    if(value.zones != null){
      zonesList = value.zones??[];
      update();
    }
  });
}

  @override
  void onInit() {
    fetchZones();
    super.onInit();
  }
}