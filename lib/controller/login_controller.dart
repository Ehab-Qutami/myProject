import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:mtm_new_design/controller/settings_controller.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../main.dart';
import '../utils/local_storage/local_storage.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool obscure = true;
  bool rememberMe = false;
  String place = "";
  FocusNode emailFocus = FocusNode();
  FocusNode passwordFocus = FocusNode();
  String scannedText = "";
  int currentPercent = 0;
  int maxPercent = 100;

  Future<bool> checkPermission() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    update();
    if (androidInfo.version.sdkInt <= 27) {
      var status = await Permission.storage.status;
      return status.isGranted;
    } else {
      var status = await Permission.manageExternalStorage.status;
      return status.isGranted;
    }
  }

  Future<void> requestPermission() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    update();
    if (androidInfo.version.sdkInt <= 27) {
      await Permission.storage.request();
    } else {
      await Permission.manageExternalStorage.request();
    }
    update();
  }

  checkRememberMe() async {
    Get.lazyPut(() => LocalStorage());
    await Get.find<LocalStorage>().fetchRememberMeStatus().then((value) {
      rememberMe = value;
      update();
    });
  }

  // Future fetchAllActivePasses() async {
  //   int p = 1;
  //   int pe = 5000;
  //   currentPercent = 1;
  //   update();
  //   for (p; p < 10; p++) {
  //     List<PersonPass> persons = [];
  //     await AppRepository().getAllActivePasses(p, pe).then((value) async {
  //       persons = value.result ?? [];
  //       if (value.isSuccess == true) {
  //         maxPercent = value.totalCount??100;
  //         currentPercent = currentPercent + persons.length - 1;
  //         update();
  //         print("FETCHED ${persons.length} ITEMS.");
  //         await sqliteService?.initializeDB().then((db) async {
  //           // db?.rawDelete("DELETE FROM PersonPass");
  //           // db?.execute('ALTER TABLE PersonPass ADD numOfPrints TEXT');
  //           db?.insert("SyncInfo",
  //               {"lastDownload":"${DateTime.now()}","lastDownloadBy":"",
  //                 "lastSync":"","lastSyncBy":"","totalCount":"${value.totalCount}"});
  //           for (var element in persons) {
  //             try {
  //               await db?.insert(
  //                 "PersonPass",
  //                 mapPassesData(element),
  //                 conflictAlgorithm: ConflictAlgorithm.replace,
  //               );
  //             } on Exception catch (e) {
  //               print("FAILED INSERT=${element.id ?? ""} CUZ:$e");
  //             }
  //           }
  //           print("INSERTED ${persons.length} ITEMS.");
  //         });
  //       }
  //     });
  //     if (persons.isEmpty && p > 1) {
  //       currentPercent = maxPercent;
  //       update();
  //       break;
  //     }
  //   }
  // }
  //
  // Map<String, dynamic> mapPassesData(PersonPass val) => {
  //   "id": val.id,
  //   "fullName": val.fullName,
  //   "passId": val.passId,
  //   "passType": val.passType,
  //   "photoUrl": val.photoUrl,
  //   "idPhotoUrl": val.nationalIdPhoto,
  //   "passExpiryDate": val.passExpiryFullDate?.toIso8601String(),
  //   "numOfPrints": val.numOfPrints,
  //   "companyName": val.companyName,
  //   "nationalityName": val.nationalityName,
  //   "nationalityFlagUrl": val.nationalityFlagUrl,
  //   "palaceName": val.palaceName,
  //   "hosterTitle": val.hosterTitle,
  //   "rankName": val.rankName,
  //   "postion": val.postion,
  //   "comment": val.comment,
  //   "requesterId": val.requesterId,
  //   "statusId": val.statusId,
  //   "statusText": val.statusText,
  //   "pdaComment": val.pdaComment,
  //   "pdaZoneComment": val.pdaZoneComment,
  //   "nationalIdPhoto": val.nationalIdPhoto,
  //   "TimeStart": val.timeStart,
  //   "TimeEnd": val.timeEnd,
  //   "Zones": "${List<dynamic>.from(val.zones!.map((x) => json.encode(x)))}",
  //   "Car": json.encode(val.car),
  //   "Weapon":
  //   "${List<dynamic>.from(val.weapons!.map((x) => json.encode(x)))}",
  // };
  //
  // Map<String, dynamic> mapCarData(Vehicle val) => {
  //   "id": val.vehicleId,
  //   "RequestID": val.requestId,
  //   "CarPlatteNumber": val.carPlatteNumber,
  //   "CarCompany": val.carCompany,
  //   "CarPassExpiryDate": val.carPassExpiryDateFull?.toIso8601String(),
  //   "CarOwnerName": val.carOwnerName,
  //   "CarManufacture": val.carManufacture,
  //   "CarModel": val.carModel,
  //   "CarYear": val.carYear,
  //   "CarColor": val.carColor,
  //   "CarVinNo": val.carVinNo,
  //   "CarLicenseExpiryDate": val.carLicenseExpiryDate,
  //   "AuthorizedDrivers":
  //   "${List<dynamic>.from(val.authorizedDrivers!.map((x) => json.encode(x)))}",
  //   "Zones": "${List<dynamic>.from(val.zones!.map((x) => json.encode(x)))}",
  // };
  //
  // Future fetchAllActiveCars() async {
  //   currentPercent = 1;
  //   update();
  //   await AppRepository().getAllActiveCars(1, 1000).then((value) async {
  //     if (value.isSuccess == true) {
  //       currentPercent = maxPercent;
  //       update();
  //       List<Vehicle> cars = value.result ?? [];
  //       await sqliteService?.initializeDB().then((db) async {
  //         for (var element in cars) {
  //           try {
  //             await db?.insert("Cars", mapCarData(element));
  //           } on Exception catch (e) {
  //             print("FAILED INSERT=${element.vehicleId ?? ""} CUZ:$e");
  //           }
  //         }
  //       });
  //     }
  //   });
  // }
  //
  // Future fetchAllUsers() async {
  //   currentPercent = 1;
  //   update();
  //   await AppRepository().getAllUsers().then((value) async {
  //     if (value.isSuccess == true) {
  //       currentPercent = maxPercent;
  //       update();
  //       List<us.User> users = [];
  //       value.result?.forEach((element) {
  //         users.addAll(element.users??[]);
  //       });
  //
  //       await sqliteService?.initializeDB().then((db) async {
  //         for (var element in users) {
  //           try {
  //             await db?.insert("Users", {
  //               "id": element.userId ?? "",
  //               "username": element.userName ?? "",
  //               "password": element.password ?? ""
  //             });
  //           } on Exception catch (e) {
  //             print("FAILED INSERT=${element.userId ?? ""} CUZ:$e");
  //           }
  //         }
  //       });
  //     }
  //   });
  // }
  // Future fetchAllZones() async {
  //   currentPercent = 1;
  //   update();
  //   await AppRepository().getAllZones().then((value) async {
  //     if (value.isSuccess == true) {
  //       currentPercent = maxPercent;
  //       update();
  //       List<Zone> zones = value.zones??[];
  //
  //       await sqliteService?.initializeDB().then((db) async {
  //         for (var element in zones) {
  //           try {
  //             await db?.insert("Zones", {
  //               "id": element.zonId ?? 0,
  //               "title": element.zoneTitle ?? "",
  //               "code": element.zoneCode ?? "",
  //               "parentId": element.parentId ?? "",
  //             });
  //           } on Exception catch (e) {
  //             print("FAILED INSERT=${element.zonId ?? ""} CUZ:$e");
  //           }
  //         }
  //       });
  //     }
  //   });
  // }
  //
  // Future<bool> getLogData() async {
  //   bool finish = false;
  //   await sqliteService?.initializeDB().then((db) async {
  //     await db?.rawQuery("SELECT * FROM PersonAccessLog").then((value) async {
  //       if (value.isNotEmpty) {
  //         Map<String, dynamic> map;
  //         List<Map<String, dynamic>> allData = [];
  //         for (var element in value) {
  //           map = element;
  //           allData.add({
  //             "requesterID": map["requesterId"],
  //             "entryType": map["entryType"],
  //             "mac": map["mac"],
  //             "username": map["username"],
  //             "gateZoneID": map["gateZoneID"],
  //             "IsLoginWithCar": map["IsLoginWithCar"],
  //             "isInquiry": map["isInquiry"],
  //             "NationalityID": "",
  //             "TransactionDate": map["createdAt"],
  //             "EntranceStatus": map["EntranceStatus"],
  //             "message": map["message"],
  //           });
  //         }
  //         print("DONE${allData.length}");
  //         await Future.delayed
  //           (const Duration(seconds: 1))
  //             .whenComplete(() async {
  //           await AppRepository().syncAccessLogData(allData).then((v) async {
  //             await db.rawDelete("DELETE FROM PersonAccessLog");
  //             await db.rawDelete("DELETE FROM PersonPass");
  //             finish = true;
  //           });
  //         });
  //       }else{
  //         finish = true;
  //       }
  //     });
  //
  //   });
  //   return finish;
  // }
  //
  // Future<bool> getSyncData() async {
  //   bool finishUsers = false;
  //   bool finishPersons = false;
  //   bool finishCars = false;
  //   bool finishZones = false;
  //   await sqliteService?.initializeDB().then((db) async {
  //     await db?.rawQuery("SELECT * FROM Users").then((value) async {
  //       if (value.isEmpty) {
  //         await fetchAllUsers().then((value) => finishUsers = true);
  //       }
  //     });
  //     await db?.rawQuery("SELECT * FROM Zones").then((value) async {
  //       if (value.isEmpty) {
  //         await fetchAllZones().then((value) => finishZones = true);
  //       }
  //     });
  //     await db?.rawQuery("SELECT * FROM PersonPass").then((value) async {
  //       if (value.isEmpty) {
  //         await fetchAllActivePasses()
  //             .then((value) => finishPersons = true);
  //       }else{
  //         print(value.length);
  //       }
  //     });
  //     await db?.rawQuery("SELECT * FROM Cars").then((value) async {
  //       if (value.isEmpty) {
  //         await fetchAllActiveCars().then((value) => finishCars = true);
  //       }
  //     });
  //   });
  //
  //   return finishUsers && finishPersons && finishCars && finishZones;
  // }

  readFile() {
    checkPermission().then((value) {
      if (value) {
        Get.lazyPut(() => SettingsController());
        Get.lazyPut(() => LocalStorage());
        Get.find<SettingsController>().readJson().then((value) {
          place = value["Gate"] ?? "";
          update();
          Get.lazyPut(() => LocalStorage());
          Get.find<LocalStorage>().fetchConfig().then((value) {});
        });
      } else {
        requestPermission();
      }
    });
  }

  // Future<LoginModel> offlineLogin(userName, password) async {
  //   LoginModel loginModel = LoginModel();
  //   await sqliteService?.initializeDB().then((db) async {
  //     await db?.rawQuery(
  //         "SELECT * FROM Users WHERE username=?", [userName]).then((value) async {
  //       if (value.isNotEmpty) {
  //         Map<String, dynamic> map = value.first;
  //         if (map["password"] == password) {
  //           await db.rawQuery("SELECT * FROM PersonPass").then((val) {
  //             if(val.isNotEmpty){
  //               loginModel = LoginModel(
  //                   isSuccess: true,
  //                   validations: null,
  //                   result: Result(
  //                     isAdmin: userName == "admin",
  //                     token: userName,
  //                     username: userName,
  //                   ));
  //             }else{
  //               loginModel =
  //                   LoginModel(isSuccess: false, result: null, validations: [
  //                     Validation(
  //                         code: "000.1",
  //                         message: "لا يمكنك الدخول لا يوجد بيانات")
  //                   ]);
  //             }
  //           });
  //         } else {
  //           loginModel =
  //               LoginModel(isSuccess: false, result: null, validations: [
  //                 Validation(
  //                     code: "005.4",
  //                     message: "الرجاء التأكد، خطأ في اسم المستخدم او كلمة المرور")
  //               ]);
  //         }
  //       } else {
  //         loginModel = LoginModel(isSuccess: false, result: null, validations: [
  //           Validation(
  //               code: "005.4",
  //               message: "الرجاء التأكد، خطأ في اسم المستخدم او كلمة المرور")
  //         ]);
  //       }
  //     });
  //   });
  //   return loginModel;
  // }
  Future<String> readFileAsString() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final path = "${directory.path}/data/VMS_Config/SettingsFile.txt";
      final file = File(path);

      if (await file.exists()) {
        final content = await file.readAsString();
        return content; // محتوى الفايل كـ String
      } else {
        return "";
      }
    } catch (e) {
      debugPrint("Error reading file as string: $e");
      return "";
    }
  }
  checkInternetConnect() async {
    if(isOfflineMode){
      await InternetConnection().internetStatus
          .then((status){
        if(status.name == "connected"){
          isOfflineMode = false;
        }
      });
    }
  }

  @override
  void onInit() {
    checkInternetConnect();
    requestPermission();
    checkPermission().then((value) {
      if (value) {
        Get.lazyPut(() => SettingsController());
        Get.find<SettingsController>().readJson().then((value) {
          Get.lazyPut(() => LocalStorage());
          Get.find<LocalStorage>().fetchConfig().then((value) {
            place = Get.find<LocalStorage>().gate ?? "";
            update();
          });
        });
      } else {
        requestPermission();
      }
    });

    super.onInit();
  }
}
