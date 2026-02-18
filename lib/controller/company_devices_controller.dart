import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mtm_new_design/controller/settings_controller.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import 'package:scanwedge/models/aimtype.dart';
import 'package:scanwedge/models/barcode_plugin.dart';
import 'package:scanwedge/scanwedge.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vibration/vibration.dart';
import '../constants/app_colors.dart';
import '../helper/helper.dart';
import '../main.dart';
import '../model/getCompaniesDevices.dart';
import '../model/person_info_model.dart';
import '../repository/app_repository.dart';
import '../utils/local_storage/local_storage.dart';

class CompanyDevicesController extends GetxController
    with SingleGetTickerProviderMixin {
  final TextEditingController barcodeController = TextEditingController();
  final TextEditingController scanDeviceController = TextEditingController();
  final TextEditingController addManualDeviceController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  final noteFocus = FocusNode();
  final FocusNode deviceFocusNode = FocusNode();
  late AnimationController fadeController;
  late AnimationController slideController;
  late Animation<double> fadeAnimation;
  late Animation<Offset> slideAnimation;
  final scanwedgePlugin = Scanwedge();
  StreamSubscription? scanEvent;
  Person? personInfo;
  CompanyDevices? companiesDevices;
  List<CompanyDevices> devicesList = [];
  bool isSelected = true;
  bool loading = false;
  bool isManualInputActive = false;
  String? projectName;
  int? gateZoneID;
  String? lastAddedDeviceId;

  _createProfile() async {
    await scanwedgePlugin.resumeScanner();
    try {
      scanwedgePlugin
          .createProfile(ScanProfile(
              profileName: 'mtm_new_design',
              packageName: 'com.mtm_new_design',
              disableKeystroke: true,
              barcodePlugin: BarcodePlugin(
                aimType: AimType.pressAndRelease,
              )))
          .then((value) {
        log("_createProfile()-$value");
      });
    } on Exception catch (e) {
      log("_createProfile()-$e");
    }
  }

  void startScanning() {
    scanEvent = scanwedgePlugin.stream.listen((event) {
      if (event.barcode.isNotEmpty) {
        final scannedCode = event.barcode.trim();
        debugPrint("Barcode Scanned: $scannedCode");

        if (personInfo == null) {
          barcodeController.text = scannedCode;
          update();
          getDataFromScanner(scannedCode);
          debugPrint("get -------------------------------");
        } else if (isManualInputActive) {
          addManualDeviceController.text = scannedCode;
          update();
          debugPrint("manual -------------------------------");
        } else {
          addDevice(scannedCode);
          debugPrint("add -------------------------------");
        }
      }
    });
  }

  Future<void> getDataFromScanner(String scannedCode) async {
    HelperWidgets.loading();
    try {
      SharedPreferences shared = await SharedPreferences.getInstance();
      shared.setString("savedIdNumber", scannedCode).toString();
      barcodeController.text = scannedCode;

      final code = scannedCode.trim();
      debugPrint(code);

      if (code.isEmpty) {
        Get.back();
        Vibration.vibrate(duration: 500);
        QuickAlert.show(
          width: Get.width < 600 ? 150 : 200,
          context: Get.context!,
          type: QuickAlertType.warning,
          title: "Warning".tr,
          text: "enter_or_scan_barcode".tr,
          confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
          titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
          backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
          textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
          confirmBtnText: "Okay".tr,
          confirmBtnTextStyle: TextStyle(
            color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
          ),
        );
        return;
      }

      String cleanScannedText(String text) {
        String noUnicode = text.replaceAll(RegExp(r'[^\x00-\x7F]'), '');
        int scIndex = noUnicode.indexOf('SC');
        if (scIndex != -1) {
          noUnicode = noUnicode.substring(0, scIndex);
        }
        List<String> parts = noUnicode
            .split(RegExp(r'[!@#$%^&*(),.?":{}|<>\\/\[\]=+\-_; \t\n\r]'));
        return parts.firstWhere((part) => part.trim().isNotEmpty,
            orElse: () => '');
      }

      final cleanedCode = cleanScannedText(code);

      final value = await AppRepository().searchPerson(cleanedCode, "0");

      debugPrint("$value ---------------------------");

      if (value.result != null && value.result!.isNotEmpty) {
        personInfo = value.result?.first;
        devicesList.clear();
        fadeController.reset();
        slideController.reset();
        fadeController.forward();
        slideController.forward();
        update();
      } else {
        debugPrint("$value ---------------------------");
        Vibration.vibrate(duration: 500);
        await QuickAlert.show(
          width: Get.width < 600 ? 150 : 200,
          context: Get.context!,
          type: QuickAlertType.error,
          title: value.statusID == 1
              ? "Under process".tr
              : value.statusID == 3
                  ? "Blocked".tr
                  : value.statusID == 4
                      ? "Rejected".tr
                      : value.statusID == 5
                          ? "Expired".tr
                          : value.statusID == 6
                              ? "Review".tr
                              : "Wrong".tr,
          text: " ${value.validations[0]["Message"]}",
          confirmBtnText: "Okay".tr,
          customAsset: value.statusID == 3
              ? 'assets/black.png'
              : value.statusID == 5
                  ? 'assets/red.png'
                  : value.statusID == 1
                      ? 'assets/orange.png'
                      : value.statusID == 4
                          ? 'assets/grey.png'
                          : value.statusID == 6
                              ? 'assets/pink.png'
                              : "assets/red.png",
            confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
            titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
            textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            confirmBtnTextStyle: TextStyle(
              color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
            )
        );
        if (Get.isDialogOpen == false) {
          Get.back();
        }
      }
    } catch (e, s) {
      debugPrint("Error in getDataFromScanner: $e\n$s");
      await QuickAlert.show(
        width: Get.width < 600 ? 150 : 200,
        context: Get.context!,
        type: QuickAlertType.error,
        title: "Warning".tr,
        text: "employee_search_error".tr,
        confirmBtnText: "Okay",
        confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
        titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
        backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
        textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
        confirmBtnTextStyle: TextStyle(
          color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
        ),
      );
    } finally {
      if (Get.isDialogOpen ?? false) {
        Get.back();
      }
    }
  }

  Future<int?> readPlaceWithoutPermission() async {
    if (!Get.isRegistered<SettingsController>()) {
      Get.lazyPut(() => SettingsController());
    }
    if (!Get.isRegistered<LocalStorage>()) {
      Get.lazyPut(() => LocalStorage());
    }

    final settingsController = Get.find<SettingsController>();
    final localStorage = Get.find<LocalStorage>();

    final value = await settingsController.readJson();
    await localStorage.fetchConfig();
    gateZoneID = value["GateZoneID"] ?? 0;
    debugPrint("$gateZoneID");
    return gateZoneID;
  }
  Future<void> addDevice(String scannedCode) async {
    final code = scannedCode.trim();
    await readPlaceWithoutPermission();
    final getOperationDevices = await AppRepository().getOperationDevices(code);
    final getCompaniesDevices = await AppRepository().getCompaniesDevices(code);
    final opList = getOperationDevices.result ?? [];
    final compList = getCompaniesDevices.result ?? [];

    if (opList.isNotEmpty) {
      companiesDevices = opList.first;
    } else if (compList.isNotEmpty) {
      companiesDevices = compList.first;
    } else {
      companiesDevices = null;
    }
    if (gateZoneID == companiesDevices?.projectId) {
      if (personInfo != null) {
        SharedPreferences shared = await SharedPreferences.getInstance();
        shared.setString("savedDevices", scannedCode).toString();
        // List<int> palaceDevicesIds = companiesDevicesList.map((e) => e.palaceDevicesId ?? 0).toList();
        // shared.setStringList(
        //   "palaceDevicesIds",
        //   palaceDevicesIds.map((e) => e.toString()).toList(),
        // );
        // shared.setInt("palaceDevicesId",  companiesDevices?.palaceDevicesId ?? 0);
      }
      if (code.isEmpty) return;
      if (Get.currentRoute == "/OperationDevices") {
        final value = await AppRepository().getOperationDevices(code);
        if (value.result != null && value.result!.isNotEmpty) {
          companiesDevices = value.result?.first;
          fadeController.reset();
          slideController.reset();
          fadeController.forward();
          slideController.forward();
          update();
        } else {
          Vibration.vibrate(duration: 500);
          QuickAlert.show(
            width: Get.width < 600 ? 150 : 200,
            context: Get.context!,
            type: QuickAlertType.error,
            title: "Warning".tr,
            text: "device_not_found".trParams({
              "code": code
            }),
            confirmBtnText: "Okay".tr,
            confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
            titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
            textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            confirmBtnTextStyle: TextStyle(
              color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
                fontSize: 16
            ),
          );
          return;
        }

        companiesDevices = value.result?.first;

        final existsLocal = devicesList.any(
          (device) => (device.deviceNumber ?? '').trim() == code,
        );

        if (existsLocal) {
          Vibration.vibrate(duration: 500);
          QuickAlert.show(
            width: Get.width < 600 ? 150 : 200,
            context: Get.context!,
            type: QuickAlertType.warning,
            title: "Warning".tr,
            text: "device_already_exists".trParams({
              "code": code,
            }),
            confirmBtnText: "Okay".tr,
            confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
            titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
            textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            confirmBtnTextStyle: TextStyle(
              color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
                fontSize: 16
            ),
          );
          scanDeviceController.clear();
          addManualDeviceController.clear();
          return;
        }
        final matches = value.result!
            .where((d) => (d.deviceNumber ?? '').trim() == code)
            .toList();

        if (matches.isEmpty) {
          Vibration.vibrate(duration: 500);
          QuickAlert.show(
            width: Get.width < 600 ? 150 : 200,
            context: Get.context!,
            type: QuickAlertType.error,
            title: "Warning".tr,
            text: "device_not_found".trParams({
              "code":code
            }),
            confirmBtnText: "Okay".tr,
            confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
            titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
            textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            confirmBtnTextStyle: TextStyle(
              color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
                fontSize: 16
            ),
          );
          scanDeviceController.clear();
          addManualDeviceController.clear();
          return;
        }
        final deviceInfo = matches.first;
        devicesList.add(deviceInfo);
        fadeController.reset();
        slideController.reset();
        fadeController.forward();
        slideController.forward();
        update();

        scanDeviceController.clear();
        addManualDeviceController.clear();
      } else {
        final value = await AppRepository().getCompaniesDevices(code);
        if (value.result != null && value.result!.isNotEmpty) {
          companiesDevices = value.result?.first;
          fadeController.reset();
          slideController.reset();
          fadeController.forward();
          slideController.forward();
          update();
        } else {
          Vibration.vibrate(duration: 500);
          QuickAlert.show(
            width: Get.width < 600 ? 150 : 200,
            context: Get.context!,
            type: QuickAlertType.error,
            title: "Warning".tr,
            text: "device_not_found".trParams({
              "code":code
            }),
            confirmBtnText: "Okay".tr,
            confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
            titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
            textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            confirmBtnTextStyle: TextStyle(
              color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
                fontSize: 16
            ),
          );
          return;
        }

        companiesDevices = value.result?.first;

        final existsLocal = devicesList.any(
          (device) => (device.deviceNumber ?? '').trim() == code,
        );

        if (existsLocal) {
          Vibration.vibrate(duration: 500);
          QuickAlert.show(
            width: Get.width < 600 ? 150 : 200,
            context: Get.context!,
            type: QuickAlertType.warning,
            title: "Warning".tr,
            text: "device_already_exists".tr,
            confirmBtnText: "Okay".tr,
            confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
            titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
            textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            confirmBtnTextStyle: TextStyle(
              color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
                fontSize: 16
            ),
          );
          scanDeviceController.clear();
          addManualDeviceController.clear();
          return;
        }
        final matches = value.result!
            .where((d) => (d.deviceNumber ?? '').trim() == code)
            .toList();

        if (matches.isEmpty) {
          Vibration.vibrate(duration: 500);
          QuickAlert.show(
            width: Get.width < 600 ? 150 : 200,
            context: Get.context!,
            type: QuickAlertType.error,
            title: "Warning".tr,
            text: "device_not_found".trParams({
              "code":code
            }),
            confirmBtnText: "Okay".tr,
            confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
            titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
            textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
            confirmBtnTextStyle: TextStyle(
              color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
                fontSize: 16
            ),

          );
          scanDeviceController.clear();
          addManualDeviceController.clear();
          return;
        }
        final deviceInfo = matches.first;
        devicesList.add(deviceInfo);
        fadeController.reset();
        slideController.reset();
        fadeController.forward();
        slideController.forward();
        update();

        scanDeviceController.clear();
        addManualDeviceController.clear();
      }
    } else {
      Vibration.vibrate(duration: 500);
      await QuickAlert.show(
        width: Get.width < 600 ? 150 : 200,
        context: Get.context!,
        type: QuickAlertType.warning,
        title: "Warning".tr,
        text: companiesDevices?.projectName != null ?
        "device_exists_in_other_project".trParams({
          "code": code,
          "project": companiesDevices?.projectName,
        }) : "no_devices_found_for_code".tr,
        titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
        backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
        textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
        confirmBtnText: "Okay".tr,
        confirmBtnTextStyle: TextStyle(
            color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
          fontSize: 16
               ),
        confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
      );
    }
  }


  @override
  void onInit() {
    super.onInit();
    _createProfile();
    startScanning();
    fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    fadeAnimation =
        CurvedAnimation(parent: fadeController, curve: Curves.easeIn);
    slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
            CurvedAnimation(parent: slideController, curve: Curves.easeOut));
    fadeController.forward();
    slideController.forward();
    barcodeController.addListener(() {
      update();
    });
    addManualDeviceController.addListener(() {
      update();
    });
  }

  @override
  void onClose() {
    scanEvent?.cancel();
    noteFocus.dispose();
    barcodeController.dispose();
    scanDeviceController.dispose();
    addManualDeviceController.dispose();
    fadeController.dispose();
    slideController.dispose();
    super.dispose();
  }
}
