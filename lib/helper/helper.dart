import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import 'package:vibration/vibration.dart';

import '../constants/app_colors.dart';
import '../main.dart';
import '../view/widgets/image_viewer.dart';
final GlobalKey alertKey = GlobalKey();
class HelperWidgets {


  static loading() {
    Get.closeCurrentSnackbar();
    Get.closeAllSnackbars();
    if (Platform.isIOS) {
      Get.dialog(
           Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              LoadingAnimationWidget.threeArchedCircle(
                  color: AppColors.mainColor,
                  size: 50
              ),
            ],
          ),
          barrierColor: Get.theme.scaffoldBackgroundColor.withValues(alpha: 0.6),
          barrierDismissible: true);
    } else {
      Get.dialog(
           PopScope(
             canPop: true,
             onPopInvoked: (val){
               // print("onPopInvoked$val");
               // Get.lazyPut(() => PersonInfoController());
               // Get.find<PersonInfoController>().isDialogOpen = false;
               // Get.find<PersonInfoController>().update();
             },
             child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child:  LoadingAnimationWidget.staggeredDotsWave(
                        color: themeMode == "light" ? Get.currentRoute == "/EntryCompaniesDevices" ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red :  AppColors.mainColor : AppColors.white,
                        size: Get.width < 600 ? 40 : 70
                    ),
                  ),
                ),
              ],
                       ),
           ),
          barrierColor: themeMode == "light"?
          Colors.black54.withValues(alpha: 0.5):
          Colors.white54.withValues(alpha: 0.5),
          barrierDismissible: false);
    }
  }
  void showHint(String title, message) {
    HapticFeedback.mediumImpact();
    Get.closeCurrentSnackbar();
    Get.closeAllSnackbars();
    Get.snackbar(title, '$message',
        icon: Icon(
          Icons.check_circle,
          color: Colors.green.shade800,
        ),
        backgroundColor: Colors.white,
        duration: const Duration(seconds: 3));
  }

  void showError(String title, message) {
    HapticFeedback.mediumImpact();
    Get.closeCurrentSnackbar();
    Get.closeAllSnackbars();
    Get.snackbar(title, '$message',
        icon: const Icon(
          Icons.cancel,
          color: Colors.red,
        ),
        backgroundColor: Colors.white,
        duration: const Duration(seconds: 3));
  }
  static errorBar({String? title, String? message, Widget? icon}) {
    Get.closeCurrentSnackbar();
    Get.closeAllSnackbars();
    Get.snackbar(title ?? "",
        message ?? "",
        titleText: Text(
          title ?? "",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20
          ),
        ),
        messageText: Text(
          message ?? "",
          style:  TextStyle(
            fontSize: 19,
            color: AppColors.paragraphColor
          ),
        ),
        icon: icon, duration: const Duration(seconds: 3));
  }

  Future<void> showErrorPopup(String title, message) async {
    await Vibration.vibrate(duration: 350);
    QuickAlert.show(
      width: Get.width < 600 ? 150 : 200,
      context: Get.context!,
      type: QuickAlertType.error,
      title: title,
      text: '$message',
      confirmBtnText: "Okay".tr,
      confirmBtnColor: themeMode == "light" ? AppColors.mainColor : themeMode == "custom" ? AppColors.greenColor : AppColors.mainColor,
     textColor: themeMode == "light" ? AppColors.blockedColor : themeMode == "custom" ? AppColors.blockedColor : AppColors.white,
      titleColor: themeMode == "light" ? AppColors.blockedColor : themeMode == "custom" ? AppColors.blockedColor : AppColors.white,
      backgroundColor: themeMode ==
          "light"
          ? AppColors
          .white
          : themeMode == "custom"
          ? AppColors.white
          : AppColors.blockedColor,
      disableBackBtn: true,
      onConfirmBtnTap: (){
        Get.back();
      },
    );
  }
  // Future<void> showErrorPopupActive(String title, message) async {
  //   await Vibration.vibrate(duration: 350);
  //   QuickAlert.show(
  //     context: Get.context!,
  //     type: QuickAlertType.warning,
  //     title: "بوابة خاطئة",
  //     text: '$message',
  //     confirmBtnText: "Okay".tr,
  //     confirmBtnColor: AppColors.mainColor,
  //     disableBackBtn: true,
  //     onConfirmBtnTap: (){
  //       Get.lazyPut(() => PersonInfoController());
  //       Get.find<PersonInfoController>().isDialogOpen = false;
  //       Get.find<PersonInfoController>().update();
  //       Get.back();
  //     },
  //   );
  // }
  // Future<void> showErrorPopupInactive(String title, message) async {
  //   await Vibration.vibrate(duration: 350);
  //   QuickAlert.show(
  //     context: Get.context!,
  //     type: QuickAlertType.error,
  //     title: "بوابة خاطئة",
  //     text: '$message',
  //     confirmBtnText: "Okay".tr,
  //     confirmBtnColor: AppColors.mainColor,
  //     disableBackBtn: true,
  //     onConfirmBtnTap: (){
  //       Get.lazyPut(() => PersonInfoController());
  //       Get.find<PersonInfoController>().isDialogOpen = false;
  //       Get.find<PersonInfoController>().update();
  //       Get.back();
  //     },
  //   );
  // }
  Future<void> showErrorPopupID(String title, message) async {
    await Vibration.vibrate(duration: 350);
    QuickAlert.show(
      width: Get.width < 600 ? 150 : 200,
      context: Get.context!,
      type: QuickAlertType.info,
      title: title,
      text: '$message',
      confirmBtnText: "Okay".tr,
      confirmBtnTextStyle: TextStyle(color: themeMode == "light" ? AppColors.white : AppColors.blockedColor,) ,
      confirmBtnColor: themeMode == "light" ? AppColors.mainColor : themeMode == "custom" ? AppColors.greenColor : AppColors.white,
      textColor: themeMode == "light" ? AppColors.blockedColor : themeMode == "custom" ? AppColors.blockedColor : AppColors.white,
      titleColor: themeMode == "light" ? AppColors.blockedColor : themeMode == "custom" ? AppColors.blockedColor : AppColors.white,
      backgroundColor: themeMode ==
          "light"
          ? AppColors
          .white
          : themeMode == "custom"
          ? AppColors.white
          : AppColors.blockedColor,
      disableBackBtn: true,
      onConfirmBtnTap: (){
        Get.back();
      },
    );
  }
  // Future<void> showWarPopup(String title, message) async {
  //   await Vibration.vibrate(duration: 350);
  //   QuickAlert.show(
  //     context: Get.context!,
  //     type: QuickAlertType.error,
  //     title: title,
  //     text: '$message',
  //     confirmBtnText: "Okay".tr,
  //     onConfirmBtnTap: (){
  //       Get.lazyPut(() => PersonInfoController());
  //       Get.find<PersonInfoController>().isDialogOpen = false;
  //       Get.find<PersonInfoController>().update();
  //       Get.back();
  //     },
  //     confirmBtnColor: AppColors.mainColor,
  //     disableBackBtn: true
  //   );
  // }
  // Future<void> showInfoPopup(String title, message) async {
  //   await Vibration.vibrate(duration: 350);
  //   QuickAlert.show(
  //     context: Get.context!,
  //     type: QuickAlertType.info,
  //     title: title,
  //     text: '$message',
  //     confirmBtnText: "Okay".tr,
  //       onConfirmBtnTap: (){
  //         Get.lazyPut(() => PersonInfoController());
  //         Get.find<PersonInfoController>().isDialogOpen = false;
  //         Get.find<PersonInfoController>().update();
  //         Get.back();
  //       },
  //     confirmBtnColor: AppColors.mainColor,
  //     disableBackBtn: true
  //   );
  // }
  // Future<void> showNotePopup(String title, message) async {
  //   await Vibration.vibrate(duration: 350);
  //   QuickAlert.show(
  //     context: Get.context!,
  //     type: QuickAlertType.custom,
  //     title: title,
  //     text: '$message',
  //     widget: Container(),
  //     customAsset: "assets/note_popup_icon.gif",
  //     confirmBtnText: "Okay".tr,
  //       onConfirmBtnTap: (){
  //         Get.lazyPut(() => PersonInfoController());
  //         Get.find<PersonInfoController>().isDialogOpen = false;
  //         Get.find<PersonInfoController>().update();
  //         Get.back();
  //       },
  //     confirmBtnColor: AppColors.mainColor,
  //     disableBackBtn: true
  //   );
  // }
  // Future<void> showZoneNotePopup(String title, message) async {
  //   await Vibration.vibrate(duration: 350);
  //   QuickAlert.show(
  //     context: Get.context!,
  //     type: QuickAlertType.custom,
  //     title: title,
  //     text: '$message',
  //     widget: Container(),
  //     customAsset: "assets/zone_note_popup.gif",
  //     confirmBtnText: "Okay".tr,
  //       onConfirmBtnTap: (){
  //         Get.lazyPut(() => PersonInfoController());
  //         Get.find<PersonInfoController>().isDialogOpen = false;
  //         Get.find<PersonInfoController>().update();
  //         Get.back();
  //       },
  //     confirmBtnColor: AppColors.mainColor,
  //     disableBackBtn: true
  //   );
  // }
  void showAlert(title,message) {
    showDialog(
        context: Get.context!,
        barrierDismissible: title == "Code #001"?false:true,
        builder: (context) => AlertDialog(
          title: Text(
            title,
            style: const TextStyle(
                fontSize: 18,
                fontFamily: "andlso",
                color: Colors.black
            ),
          ),
          content: Text(
            message,
            textAlign: TextAlign.end,
            style: const TextStyle(
                fontSize: 15,
                fontFamily: "",
                color: Colors.black
            ),
          ),
          actions: [
            InkWell(
              onTap: (){
                if(title == "Code #001"){
                  SystemNavigator.pop();
                }else{
                  Get.back();
                }
              },
              child: const Text(
                "OK",
                style:  TextStyle(
                  fontFamily: "andlso",

                ),
              ),
            )
          ],
          backgroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2)
          ),
        )
    );
  }
  void showImageSheet(String image){
    Get.dialog(
        ImageViewer(image: image,),
        barrierColor: Colors.black.withValues(alpha: .9),
        barrierDismissible: true);
  }
}