import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vibration/vibration.dart';

import '../../constants/app_colors.dart';
import '../../controller/company_devices_controller.dart';
import '../../helper/helper.dart';
import '../../main.dart';
import '../../repository/app_repository.dart';
import '../widgets/device_management_view.dart';

class OperationDevices extends StatefulWidget {
  const OperationDevices({super.key});

  @override
  State<OperationDevices> createState() => _OperationDevicesState();
}

class _OperationDevicesState extends State<OperationDevices> {
  final CompanyDevicesController controller =
      Get.put(CompanyDevicesController());

  @override
  Widget build(BuildContext context) {
    return DeviceManagementView(
      appBarTitle: "Operation Device".tr,
      searchTitle: "Assign & Receive Devices".tr,
      searchSubtitle: "Enter Job Number or Id Number or Scan Barcode".tr,
      searchIcon: LucideIcons.scanLine,
      bottomActions: GetBuilder<CompanyDevicesController>(
        builder: (controller) => Row(
          children: [
            Expanded(
              child: DeviceActionButton(
                  label: "receiveDeviceFromEmployee".tr,
                  icon: LucideIcons.arrowBigDownDash,
                  bgColor: themeMode == "light"
                      ? const Color(0xFF1E40AF)
                      : Colors.grey,
                  textColor: Colors.white,
                  onTap: () {
                    try {
                      _handleAction(controller, "receive");
                    } on Exception catch (error, stackTrace) {
                      FirebaseCrashlytics.instance.recordError(
                          error, stackTrace,
                          reason: "on pressed receive");
                    }
                  }),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: DeviceActionButton(
                  label: "deliver_device_to_employee".tr,
                  icon: LucideIcons.arrowBigUpDash,
                  bgColor: AppColors.customGray.withValues(alpha: 0.45),
                  textColor: themeMode == "light"
                      ? AppColors.blockedColor
                      : AppColors.white,
                  isOutlined: true,
                  onTap: () {
                    try {
                      _handleAction(controller, "assign");
                    } on Exception catch (error, stackTrace) {
                      FirebaseCrashlytics.instance.recordError(
                          error, stackTrace,
                          reason: "on pressed assign");
                    }
                  }),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleAction(
      CompanyDevicesController controller, String actionType) async {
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
          width: Get.width < 600 ? 150 : 200,
          context: Get.context!,
          type: QuickAlertType.warning,
          title: "Warning".tr,
          text: "Please Choose At Least One Device To Continue".tr,
          confirmBtnText: "OK".tr,
          confirmBtnColor: AppColors.mainColor,
        );
        return;
      }

      HelperWidgets.loading();

      final response = await AppRepository()
          .operationDevices(selectedIds, action: actionType);

      if (Get.isDialogOpen ?? false) Get.back();

      QuickAlertType alertType = QuickAlertType.error;
      switch (response.status.toLowerCase()) {
        case "success":
          alertType = QuickAlertType.success;
          controller.noteController.clear();
          break;
        case "warning":
          controller.devicesList.map((device) {
            if (device.lastTransactionType == 0) {
              alertType = QuickAlertType.warning;
            } else {
              alertType = QuickAlertType.warning;
              controller.noteController.clear(); //////////////////////
            }
          });
          break;
        default:
          alertType = QuickAlertType.error;
      }

      if (response.processedIds.isNotEmpty) {
        controller.devicesList.removeWhere(
            (d) => response.processedIds.contains(d.palaceDevicesId));
      }

      if (controller.devicesList.isEmpty) {
        controller.personInfo = null;
        controller.barcodeController.clear();
      }

      controller.update();
      Vibration.vibrate(duration: 500);
      QuickAlert.show(
        width: Get.width < 600 ? 150 : 200,
        context: Get.context!,
        type: alertType,
        customAsset: actionType == "assign"
            ? 'assets/grey.png'
            : actionType == "receive"
                ? 'assets/blue.jpg'
                : null,
        title: actionType == "assign"
            ? "assign".tr
            : actionType == "receive"
                ? "receive".tr
                : actionType,
        titleColor:
            themeMode == "light" ? AppColors.blockedColor : AppColors.white,
        backgroundColor:
            themeMode == "light" ? AppColors.white : AppColors.blockedColor,
        text: response.message,
        textColor:
            themeMode == "light" ? AppColors.blockedColor : AppColors.white,
        confirmBtnText: "OK".tr,
        confirmBtnTextStyle: TextStyle(
            color: themeMode == "light"
                ? AppColors.white
                : AppColors.blockedColor),
        confirmBtnColor:
            themeMode == "light" ? AppColors.mainColor : AppColors.white,
        onConfirmBtnTap: () {
          Get.back();
          controller.fadeController
            ..reset()
            ..forward();
          controller.slideController
            ..reset()
            ..forward();
          controller.update();
        },
      );
    } catch (e) {
      if (Get.isDialogOpen ?? false) Get.back();
      Vibration.vibrate(duration: 500);
      QuickAlert.show(
          width: Get.width < 600 ? 150 : 200,
          context: Get.context!,
          type: QuickAlertType.error,
          title: "Warning".tr,
          text: e.toString(),
          confirmBtnColor: themeMode == "light"
              ? Get.currentRoute == "/EntryCompaniesDevices"
                  ? AppColors.activeColor
                  : Get.currentRoute == "/ExitCompaniesDevices"
                      ? AppColors.red
                      : AppColors.mainColor
              : AppColors.white,
          titleColor:
              themeMode == "light" ? AppColors.blockedColor : AppColors.white,
          backgroundColor:
              themeMode == "light" ? AppColors.white : AppColors.blockedColor,
          textColor:
              themeMode == "light" ? AppColors.blockedColor : AppColors.white,
          confirmBtnTextStyle: TextStyle(
            color:
                themeMode == "light" ? AppColors.white : AppColors.blockedColor,
          ));
    }
  }
}
