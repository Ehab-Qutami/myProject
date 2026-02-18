import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../controller/settings_controller.dart';
import '../../main.dart';

class LocalStorage extends GetxController{
  String? ipAddress ;
  String? ipAddress2;
  String? ipAddress3;
  int? gateZoneId;
  String? gate;
  int? actionEntry;
  int? sessionTimedOut;
  String? place;
  bool? checkCertificate;
  bool scanByCamera = false;
  bool? showVehicleInfo;
  late bool directCheck;
  late bool isQuestionMode;
  Future<void> loadFromFile() async {
    try {
      final settingsController = Get.find<SettingsController>();
      final path = await settingsController.localPath;
      File settingsFile = File("$path/VMS_Config/SettingsFile.txt");

      if (!await settingsFile.exists()) return;

      final content = await settingsFile.readAsString();
      final data = json.decode(content);

      directCheck = data["directCheck"] ?? false;
      isQuestionMode = data["IsQuestionMode"] ?? false;
      actionEntry = data["ActionEntry"] ?? 1;

      update(); // فورًا يحدث UI و GetBuilder
    } catch (e) {
      debugPrint("Error loading LocalStorage from file: $e");
    }
  }

  Future<bool> saveConfig(data) async {
    bool success = true;
    SharedPreferences shared = await SharedPreferences.getInstance();
    if(data["IP1"] == null|| data["IP1"] == ""){
      success = false;
      update();
    }else{
      await shared.setString("ipAddress", data["IP1"]??"");
      await shared.setString("ipAddress2", data["IP2"]??"");
      await shared.setString("ipAddress3", data["IP3"]??"");
      await shared.setInt("gateZoneId", data["GateZoneID"]);
      await shared.setInt("actionEntry", data["ActionEntry"]);
      await shared.setInt("sessionTimedOut", data["SessionTimeOut"]);
      await shared.setString("gate", data["Gate"]??"");
      await shared.setString("place", data["Place"]??"");
      await shared.setBool("checkCertificate", data["checkCertificate"]);
      await shared.setBool("showVehicleInfo", data["showVehicleInfo"]);
      await shared.setBool("directCheck", data["directCheck"]);
      await shared.setBool("IsQuestionMode", data["IsQuestionMode"]);
      update();
    }
    update();
    return success;
  }
  Future fetchConfig() async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    ipAddress = shared.getString("ipAddress")??"";
    ipAddress2 = shared.getString("ipAddress2")??"";
    ipAddress3 = shared.getString("ipAddress3")??"";
    gateZoneId = shared.getInt("gateZoneId")??0;
    actionEntry = shared.getInt("actionEntry")??0;
    sessionTimedOut = shared.getInt("sessionTimedOut")??0;
    gate = shared.getString("gate")??"";
    place = shared.getString("place")??"";
    checkCertificate = shared.getBool("checkCertificate")??false;
    showVehicleInfo = shared.getBool("showVehicleInfo")??false;
    directCheck = shared.getBool("directCheck")??false;
    isQuestionMode = shared.getBool("IsQuestionMode")??false;
    ip = shared.getString("ipAddress")??"";
    update();
  }

  Future<void> saveUsernameAndPass(username,password) async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    await shared.setString("username", username);
    // await shared.setString("fullName", fullName);
    await shared.setString("password", password);
  }
  Future<void> saveUserToken(token) async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    await shared.setString("token", token);
  }
  Future<void> saveRememberMeStatus(status) async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    await shared.setBool("remember_me_status", status);
  }
  Future<bool> fetchRememberMeStatus() async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    bool status = shared.getBool("remember_me_status")??false;
    return status;
  }
  Future<String> fetchUsername() async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String name = shared.getString("username")??"";
    debugPrint("name$name");
    return name;
  }
  Future<String> fetchPassword() async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String pass = shared.getString("password" )??"";
    debugPrint("pass$pass");
    return pass;
  }


}