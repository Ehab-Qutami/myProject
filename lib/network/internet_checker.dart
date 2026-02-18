// import 'dart:async';
// import 'package:get/get.dart';
// import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
// import '../helper/helper.dart';
//
// class InternetChecker extends GetxController {
//   StreamSubscription<InternetStatus>? subscription;
//   bool isPopupShown = false; // فلتر لمنع تكرار pop-up
//   bool isLoaderShown = false; // متابعة حالة اللودر
//
//   @override
//   void onInit() {
//     super.onInit();
//
//     subscription = InternetConnection().onStatusChange.listen((status) async {
//       print("InternetConnection_status=${status.name}");
//
//       if (status == InternetStatus.disconnected) {
//         if (!isLoaderShown) {
//           HelperWidgets.loading();
//           isLoaderShown = true;
//         }
//
//         if (!isPopupShown) {
//           isPopupShown = true;
//           await HelperWidgets().showErrorPopup(
//             "No Internet",
//             "Please check your connection",
//           );
//           isPopupShown = false;
//         }
//       } else if (status == InternetStatus.connected) {
//         if (isLoaderShown) {
//           Get.back();
//           isLoaderShown = false;
//         }
//       }
//     });
//   }
//
//   @override
//   void onClose() {
//     subscription?.cancel();
//     super.onClose();
//   }
// }
//
//
// class HostActive {
//   final String ip;
//   final bool isActive;
//   const HostActive(this.ip, this.isActive);
//   @override
//   String toString() {
//     return "Instance of 'HostActive(ip:$ip, isActive:$isActive);'";
//   }
// }
