import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:device_information/device_information.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;

import '../helper/helper.dart';
import '../utils/local_storage/local_storage.dart';

class SettingsController extends GetxController{
  Future<String> get localPath async {
    Directory? directory;
    try {
      if (Platform.isIOS) {
        directory = await getApplicationDocumentsDirectory();
      } else {
        directory = Directory('/storage/emulated/0/Android');
        await getExternalStorageDirectory().then((value) => debugPrint(value?.path??""));

        if (!await directory.exists()) directory = await getExternalStorageDirectory();
      }
    } catch (err, stack) {
      debugPrint("Cannot get download folder path: $stack");
      HelperWidgets().showAlert("Code #001", "الرجاء التأكد من اعدادات البرنامج من مدير النظام");
    }
    return directory?.path??"";
  }

  Future<bool> checkPermission() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    int sdk = androidInfo.version.sdkInt;
    update();

    if (sdk <= 29) {
      // Android 10 وأقل
      var storageStatus = await Permission.storage.status;
      var phoneStatus = await Permission.phone.status;

      if (storageStatus.isGranted && phoneStatus.isGranted) {
        // final image = await saveImage(
        //     "${ApiUrls.flagImagePath}/DZ.PNG",
        //     "TEST_IMG_FUNC.PNG");
        // print(image);
      }

      return storageStatus.isGranted && phoneStatus.isGranted;

    } else {
      // Android 11 وما فوق
      var manageStatus = await Permission.manageExternalStorage.status;
      var phoneStatus = await Permission.phone.status;

      if (manageStatus.isGranted && phoneStatus.isGranted) {
        // final image = await saveImage(
        //     "${ApiUrls.flagImagePath}/DZ.PNG",
        //     "TEST_IMG_FUNC.PNG");
        // print(image);
      }

      return manageStatus.isGranted && phoneStatus.isGranted;
    }
  }
  Future<void> requestPermission() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    int sdk = androidInfo.version.sdkInt;
    update();

    if (sdk <= 29) {
      // Android 10 وأقل
      if (!await Permission.storage.isGranted) {
        await Permission.storage.request();
      }
      if (!await Permission.phone.isGranted) {
        await Permission.phone.request();
      }
    } else {
      // Android 11 وما فوق
      if (!await Permission.manageExternalStorage.isGranted) {
        await Permission.manageExternalStorage.request();
      }
      if (!await Permission.phone.isGranted) {
        await Permission.phone.request();
      }
    }
    update();
  }

  Future<dynamic> readJson() async {
    File? settingsFile;
    // String text = '{"IP1":"http://192.168.8.32/POC02052017","IP2":"http://192.168.8.32/POC02052017","IP3":"http://192.168.8.32/POC02052017","GateZoneID":4,"Gate":"بوابة جنوبية-جدة","ActionEntry":1,"SessionTimeOut":30,"Place":"قصر روزSC","checkCertificate":true,"showVehicleInfo":true,"directCheck":true,"IsQuestionMode":false}';
    try {
      await localPath.then((value) {
        // print(value);
        settingsFile = File("$value/VMS_Config/SettingsFile.txt");
      });

      // await settingsFile!.writeAsString(text);
      final String response = await settingsFile!.readAsString();
      final data = await json.decode(response);
      LocalStorage().saveConfig(data);
      debugPrint(data.toString());
      return data;
    } on Exception catch (e) {
      try {
        await localPath.then((value) {
          // print(value);
          settingsFile = File("$value/VMS_Config/SettingsFile.txt");
        });

        // await settingsFile!.writeAsString(text);
        final String response = await settingsFile!.readAsString();
        final data = await json.decode(response);
        LocalStorage().saveConfig(data);
        debugPrint(data.toString());
        return data;
      } on Exception catch (e) {
        debugPrint("on Exception catch $e");
        HelperWidgets().showAlert("Code #001", "الرجاء التأكد من اعدادات البرنامج من مدير النظام");
      }
    }
  }

  Future<String?> getOrCreateDeviceUniqueId() async {
    try {
      final directory = Directory('/storage/emulated/0/AppSharedFolder');
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }

      final zebraFile = File("${directory.path}/DeviceId.txt");

      String? deviceId;

      if (await zebraFile.exists()) {
        String fileContent = await zebraFile.readAsString();
        if (fileContent.isNotEmpty) {
          deviceId = fileContent;
          debugPrint("Using existing DeviceId from file: $deviceId");
          return deviceId;
        }
      }

      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      if (androidInfo.serialNumber.isNotEmpty &&
          androidInfo.serialNumber != "unknown") {
        deviceId = androidInfo.serialNumber;
        debugPrint("Using Serial as DeviceId: $deviceId");
      } else {
        String? imeiNo = await DeviceInformation.deviceIMEINumber;
        if (imeiNo != null && imeiNo.isNotEmpty) {
          deviceId = imeiNo;
          debugPrint("Using IMEI as DeviceId: $deviceId");
        }
      }

      deviceId ??= const Uuid().v4();
      debugPrint("Created new UUID as DeviceId: $deviceId");

      await zebraFile.writeAsString(deviceId);
      debugPrint("DeviceId written to shared file: $deviceId");

      return deviceId;
    } catch (e) {
      debugPrint("getOrCreateDeviceUniqueId Exception: $e");
      return null;
    }
  }


  Future<String> createFolder(String cow) async {
    final dir = Directory('${(
        await getExternalStorageDirectory())!.path}/$cow');
    var status = await Permission.storage.status;
    if (!status.isGranted) {
      await Permission.storage.request();
    }
    if ((await dir.exists())) {
      return dir.path;
    } else {
      dir.create();
      return dir.path;
    }
  }

  Future<String> saveImage(url,name) async {
    String result;
    final imagesPath = await createFolder("images");

    try {
      final response = await http.get(Uri.parse(url));
      final file = File(join(imagesPath, '$name'));

      file.writeAsBytesSync(response.bodyBytes);
      result = file.path;
    } on Exception catch (e) {
      debugPrint("saveImageException$e");
      result = "";
    }
    return result;
  }
  Future<void> updateSettingsFile(String key, dynamic newValue) async {
    try {
      final path = await localPath;
      File settingsFile = File("$path/VMS_Config/SettingsFile.txt");

      if (!await settingsFile.exists()) {
        HelperWidgets().showAlert("Error", "Settings file not found!");
        return;
      }

      // قراءة محتوى الملف الحالي
      String content = await settingsFile.readAsString();
      Map<String, dynamic> data = json.decode(content);

      // تعديل القيمة المطلوبة
      data[key] = newValue;

      // كتابة الملف مرة ثانية
      await settingsFile.writeAsString(json.encode(data));

      // تحديث LocalStorage مباشرة
      LocalStorage().saveConfig(data);

      debugPrint("Settings updated: $key = $newValue");
    } catch (e) {
      debugPrint("updateSettingsFile Exception: $e");
      HelperWidgets().showAlert("Error", "Failed to update settings file");
    }
  }

  Future<String> saveImages(url,name) async {
    String result;
    final imagesPath = await createFolder("images");
    try {
      await FlutterDownloader.enqueue(
          url: url, savedDir: imagesPath,
          fileName: "$name",
          showNotification: false
      );
      result = "$imagesPath/$name";
    } on Exception catch (e) {
      debugPrint("saveImageException$e");
      result = "";
    }
    return result;
  }


}