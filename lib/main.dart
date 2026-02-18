import 'dart:io';
import 'dart:ui';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:device_information/device_information.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';
import 'package:mtm_new_design/utils/local_storage/local_storage.dart';
import 'package:mtm_new_design/utils/localization/translations.dart';
import 'package:mtm_new_design/view/screens/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'constants/app_theme.dart';
import 'controller/drawer_controller.dart';
import 'controller/login_controller.dart';
import 'controller/settings_controller.dart';

String appLanguage = "ar";
String themeMode = "light";
String ip = "";
String mac = "";
bool isAdmin = false;
bool isOfflineMode = false;

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SharedPreferences shared = await SharedPreferences.getInstance();
  appLanguage = shared.getString("appLanguage") ?? "ar";
  themeMode = shared.getString("themeMode") ?? "light";
  ip = shared.getString("ipAddress") ?? "";
  debugPrint("IP: $ip");

  SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual, overlays: [SystemUiOverlay.bottom]);
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await FlutterDownloader.initialize(debug: true, ignoreSsl: true);

  HttpOverrides.global = MyHttpOverrides();

  final settings = Get.put(SettingsController(), permanent: true);

  bool permissionGranted = await settings.checkPermission();
  if (!permissionGranted) {
    await settings.requestPermission();
  }

  try {
    String? fileDeviceId = await settings.getOrCreateDeviceUniqueId();
    if (fileDeviceId != null && fileDeviceId.isNotEmpty) {
      mac = fileDeviceId;
      debugPrint("Using DeviceId from file: $mac");
    } else {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      debugPrint("serialNumber=${androidInfo.serialNumber}");

      if (androidInfo.serialNumber != "unknown" &&
          androidInfo.serialNumber.isNotEmpty) {
        mac = androidInfo.serialNumber;
      } else {
        var imeiNo = await DeviceInformation.deviceIMEINumber;
        if (imeiNo != null && imeiNo.isNotEmpty) {
          mac = imeiNo;
        } else {
          mac = (await settings.getOrCreateDeviceUniqueId())!;
        }
      }
    }

    debugPrint("MAC_ID=$mac");
  } catch (e) {
    debugPrint("Error fetching device ID: $e");
    mac = (await settings.getOrCreateDeviceUniqueId())!;
    debugPrint("Fallback MAC_ID=$mac");
  }

  final localStorage = LocalStorage();
  await localStorage.fetchConfig();
  Get.put(localStorage, permanent: true);

  Get.put(MyDrawerController(), permanent: true);
  // Get.lazyPut(() => PersonInfoController(), fenix: true );
  Get.lazyPut(() => LoginController(), fenix: true);
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeData theme;
    if (themeMode == "light") {
      theme = AppTheme.lightTheme();
    } else if (themeMode == "dark") {
      theme = AppTheme.darkTheme();
    } else {
      theme = AppTheme.customTheme();
    }
    return GetMaterialApp(
      translations: Translation(),
      locale: Locale(appLanguage),
      fallbackLocale: Locale(appLanguage),
      debugShowCheckedModeBanner: false,
      theme: theme,
      darkTheme: AppTheme.darkTheme(),
      themeMode: themeMode == "light"
          ? ThemeMode.light
          : themeMode == "dark"
          ? ThemeMode.dark
          : ThemeMode.light,
      home: const LoginScreen(),
    );
  }
}

