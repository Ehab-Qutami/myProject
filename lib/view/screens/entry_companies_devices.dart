import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:mtm_new_design/main.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vibration/vibration.dart';
import '../../constants/app_colors.dart';
import '../../controller/company_devices_controller.dart';
import '../../helper/helper.dart';
import '../../repository/app_repository.dart';
import '../widgets/device_management_view.dart';

class EntryCompaniesDevices extends StatefulWidget {
  const EntryCompaniesDevices({super.key});

  @override
  State<EntryCompaniesDevices> createState() => _EntryCompaniesDevicesState();
}

class _EntryCompaniesDevicesState extends State<EntryCompaniesDevices> {
  final CompanyDevicesController controller = Get.put(CompanyDevicesController());

  @override
  Widget build(BuildContext context) {
    return DeviceManagementView(
      appBarTitle: "Devices Entry".tr,
      searchTitle: "Entry".tr,
      searchSubtitle: "Enter Job Number or Id Number or Scan Barcode".tr,
      searchIcon: LucideIcons.scanLine,
      bottomActions: GetBuilder<CompanyDevicesController>(
        builder: (controller) => DeviceActionButton(
          label: "Devices Entry".tr,
          icon: LucideIcons.arrowBigDownDash,
          bgColor: themeMode == "light" ? AppColors.activeColor : AppColors.customGray,
          textColor: Colors.white,
          isVertical: false,
          onTap: () {
            try{
              _handleAction(controller);
            } on Exception catch(error , stackTrace){
              FirebaseCrashlytics.instance.recordError(error , stackTrace , reason: "on pressed devices entry");
            }
          }
        ),
      ),
    );
  }

  Future<void> _handleAction(CompanyDevicesController controller) async {
    try {
      final shared = await SharedPreferences.getInstance();
      await shared.setString("noteDevices", controller.noteController.text);

      List<String> selectedIds = controller.devicesList
          .where((d) => d.isSelected)
          .map((d) => d.palaceDevicesId.toString())
          .toList();

      if (selectedIds.isEmpty) {
        Vibration.vibrate(duration: 500);
        QuickAlert.show(
          context: Get.context!,
          type: QuickAlertType.warning,
          title: "Warning".tr,
          text: "Please Choose At Least One Device To Continue".tr,
          confirmBtnColor: AppColors.mainColor,
        );
        return;
      }

      HelperWidgets.loading();
      final response = await AppRepository().entryDevices(selectedIds);
      if (Get.isDialogOpen ?? false) Get.back();
      QuickAlertType alertType = QuickAlertType.error;
      switch (response.status.toLowerCase()) {
        case "success":
          alertType = QuickAlertType.success;
          controller.noteController.clear();
          break;
        case "warning":
          controller.devicesList.map((device){
            if(device.lastTransactionType == 0){
              alertType = QuickAlertType.warning;
            }else{
              alertType = QuickAlertType.warning;
              controller.noteController.clear();//////////////////////
            }
          });
          break;
        default:
          alertType = QuickAlertType.error;
      }

      if (response.processedIds.isNotEmpty) {
        controller.devicesList.removeWhere((d) => response.processedIds.contains(d.palaceDevicesId));
      }
      if (controller.devicesList.isEmpty) {
        controller.personInfo = null;
        controller.barcodeController.clear();
      }
      controller.update();

      Vibration.vibrate(duration: 500);
      QuickAlert.show(
        context: Get.context!,
        type: alertType,
        title: "Devices Entry".tr,
        titleColor: themeMode == "light" ? AppColors.blockedColor : AppColors.white,
        text: response.message,
        textColor: themeMode == "light" ? AppColors.blockedColor : AppColors.white,
        backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
        confirmBtnText: "Okay".tr,
        confirmBtnColor: themeMode == "light" ?AppColors.activeColor : AppColors.customGray ,
        onConfirmBtnTap: () {
          Get.back();
          controller.fadeController..reset()..forward();
        },
      );
    } catch (e) {
      if (Get.isDialogOpen ?? false) Get.back();
      QuickAlert.show(
        context: Get.context!,
        type: QuickAlertType.error,
        title: "Wrong".tr,
        text: e.toString(),
          confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
          titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
          backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
          textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
          confirmBtnTextStyle: TextStyle(
            color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
          )
      );
    }
  }
}
