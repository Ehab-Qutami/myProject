import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../constants/api_urls.dart';
import '../main.dart';
import '../model/api_response.dart';
import '../model/getCompaniesDevices.dart';
import '../model/get_Requster_Log.dart';
import '../model/person_info_model.dart';
import '../model/zones_model.dart';
import 'package:http/http.dart' as http;

import 'auth_repository.dart';

class AppRepository {
  String requestIdValue = "" ;
  Future<ZonesModel> getAllZones() async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String token = shared.getString("token")??"";
    String basic = "";
    await AuthRepository().getBasicAuth().then((value) {
      basic = value;
    });
    var headers = {
      'lang': appLanguage.toUpperCase(),
      'Token': token,
      'Authorization': basic,
    };
    var request = http.Request('GET', Uri.parse(ApiUrls.getAllZones));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    String res = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      debugPrint(res);
      return ZonesModel.fromJson(json.decode(res));
    }
    else {
      debugPrint(response.reasonPhrase);
      debugPrint(res);
    return ZonesModel.fromJson(json.decode(res));
    }
  }

  Future<PersonInfoModel> searchPerson(idNumber, passId) async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String token = shared.getString("token") ?? "";
    String basic = await AuthRepository().getBasicAuth();

    var headers = {
      'lang': appLanguage.toUpperCase(),
      'mac': mac,
      'Token': token,
      'Authorization': basic,
    };

    var request = http.Request(
      'GET',
      Uri.parse(
        '${ApiUrls.getRequesterInformation}$idNumber',
      ),
    );

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    String res = await response.stream.bytesToString();
    debugPrint("${request.url}");

    if (response.statusCode == 200) {
      debugPrint(res);

      final jsonData = json.decode(res);
      if (jsonData['Result'] != null && jsonData['Result'].isNotEmpty) {
        final requesterId = jsonData['Result'][0]['RequesterID'];
        await shared.setInt("RequesterID", requesterId);
        debugPrint("Requester ID saved: $requesterId");

        final fullName = jsonData['Result'][0]['FullName'];
        await shared.setString("FullName", fullName ?? "");
      }

      return PersonInfoModel.fromJson(jsonData);
    } else {
      debugPrint(response.reasonPhrase);
      debugPrint(res);
      return PersonInfoModel.fromJson(json.decode(res));
    }
  }
  Future<GetCompaniesDevices> getCompaniesDevices(idNumber) async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String token = shared.getString("token") ?? "";
    String basic = await AuthRepository().getBasicAuth();

    var headers = {
      'lang': appLanguage.toUpperCase(),
      'mac': mac,
      'Token': token,
      'Authorization': basic,
    };

    var request = http.Request(
      'GET',
      Uri.parse(
        '${ApiUrls.getCompaniesDevices}$idNumber',
      ),
    );

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    String res = await response.stream.bytesToString();
    debugPrint("${request.url}");

    if (response.statusCode == 200) {
      debugPrint(res);

      final jsonData = json.decode(res);


      return GetCompaniesDevices.fromJson(jsonData);
    } else {
      debugPrint(response.reasonPhrase);
      debugPrint(res);
      return GetCompaniesDevices.fromJson(json.decode(res));
    }
  }
  Future<GetCompaniesDevices> getOperationDevices(idNumber) async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String token = shared.getString("token") ?? "";
    String basic = await AuthRepository().getBasicAuth();

    var headers = {
      'lang': appLanguage.toUpperCase(),
      'mac': mac,
      'Token': token,
      'Authorization': basic,
    };

    var request = http.Request(
      'GET',
      Uri.parse(
        '${ApiUrls.getOperationDevices}$idNumber',
      ),
    );

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    String res = await response.stream.bytesToString();
    debugPrint("${request.url}");

    if (response.statusCode == 200) {
      debugPrint(res);

      final jsonData = json.decode(res);


      return GetCompaniesDevices.fromJson(jsonData);
    } else {
      debugPrint(response.reasonPhrase);
      debugPrint(res);
      return GetCompaniesDevices.fromJson(json.decode(res));
    }
  }
  Future<EntryDevices> entryDevices(List<String> selectedDeviceIds) async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String token = shared.getString("token") ?? "";
    String username = shared.getString("username") ?? "";
    int requesterId = shared.getInt("RequesterID") ?? 0;
    String note = shared.getString("noteDevices").toString();
    String basic = await AuthRepository().getBasicAuth();
    var headers = {
      'Content-Type': 'application/json'
    };
    var request = http.Request('POST', Uri.parse(ApiUrls.entryDevices));
    request.body = json.encode({
      "SelectedRequesterId": requesterId,
      "Notes": note,
      "Action": "entry",
      "currentUserFullName": username,
      "ScannedDeviceIds":
        selectedDeviceIds
    });
    debugPrint(request.body);
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    String res = await response.stream.bytesToString();
    debugPrint("${request.url}");


    if (response.statusCode == 200) {
      debugPrint(res);
      return EntryDevices.fromJson(json.decode(res));
    } else {
      debugPrint(response.reasonPhrase);
      debugPrint(res);
      return EntryDevices.fromJson(json.decode(res));
    }
  }
  Future<EntryDevices> exitDevices(List<String> selectedDeviceIds) async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String token = shared.getString("token") ?? "";
    String username = shared.getString("username") ?? "";
    int requesterId = shared.getInt("RequesterID") ?? 0;
    String note = shared.getString("noteDevices").toString();
    String basic = await AuthRepository().getBasicAuth();
    var headers = {
      'Content-Type': 'application/json'
    };
    var request = http.Request('POST', Uri.parse(ApiUrls.exitDevices));
    request.body = json.encode({
      "SelectedRequesterId": requesterId,
      "Notes": note,
      "Action": "exit",
      "currentUserFullName": username,
      "ScannedDeviceIds":
      selectedDeviceIds
    });
    debugPrint(request.body);
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    String res = await response.stream.bytesToString();
    debugPrint("${request.url}");


    if (response.statusCode == 200) {
      debugPrint(res);
      return EntryDevices.fromJson(json.decode(res));
    } else {
      debugPrint(response.reasonPhrase);
      debugPrint(res);
      return EntryDevices.fromJson(json.decode(res));
    }
  }
  Future<EntryDevices> operationDevices(List<String> selectedDeviceIds , {required String action}) async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String token = shared.getString("token") ?? "";
    String username = shared.getString("username") ?? "";
    int requesterId = shared.getInt("RequesterID") ?? 0;
    String note = shared.getString("noteDevices").toString();
    String basic = await AuthRepository().getBasicAuth();
    var headers = {
      'Content-Type': 'application/json'
    };
    var request = http.Request('POST', Uri.parse(ApiUrls.operationDevices));
    request.body = json.encode({
      "SelectedRequesterId": requesterId,
      "Notes": note,
      "Action": action,
      "currentUserFullName": username,
      "ScannedDeviceIds":
      selectedDeviceIds
    });
    debugPrint(request.body);
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    String res = await response.stream.bytesToString();
    debugPrint("${request.url}");


    if (response.statusCode == 200) {
      debugPrint(res);
      return EntryDevices.fromJson(json.decode(res));
    } else {
      debugPrint(response.reasonPhrase);
      debugPrint(res);
      return EntryDevices.fromJson(json.decode(res));
    }
  }


  Future<ApiResponse?> insertAccessLog(passId,isLogWithCar) async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String token = shared.getString("token") ?? "";
    String actionEntry = "${shared.getInt("actionEntry") ?? 1}";
    String username = shared.getString("username") ?? "";
    String gateID = "${shared.getInt("gateZoneId") ?? 1}";
    String idNumber = shared.getString("LastIdNumber") ?? "";
    bool isQuestionMode = shared.getBool("IsQuestionMode") ?? true;


    String requestID = shared.getString("RequestID") ?? "";
    debugPrint("Using RequestID: $requestID for passId: $passId");

    String basic = await AuthRepository().getBasicAuth();

    var headers = {
      'lang': appLanguage.toUpperCase(),
      'mac': mac,
      'Token': token,
      'Authorization': basic,
    };

    var request = http.Request(
      'POST',
      Uri.parse('${ApiUrls.insertAccessLog}/'),
    );

    request.bodyFields = {
      'IDNumber': idNumber,
      'requesterID': '$passId',
      'entryType': actionEntry,
      'mac': mac,
      'username': username,
      'gateZoneID': gateID,
      'isInquiry': '$isQuestionMode',
      'IsLoginWithCar': '$isLogWithCar',
      'requestID': requestID,
    };

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    String res = await response.stream.bytesToString();
    debugPrint("${request.url}");

    if (response.statusCode == 200) {
      debugPrint(res);
      return ApiResponse.fromJson(json.decode(res));
    } else {
      debugPrint(response.reasonPhrase);
      debugPrint(res);
      return ApiResponse.fromJson(json.decode(res));
    }
  }


  Future<GetRequesterLog> getRequesterLog()async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String token = shared.getString("token") ?? "";
    String readerNo = shared.getString("mac") ?? "";
    String ip = shared.getString("ipAddress") ?? "";
    String basic = "";
    await AuthRepository().getBasicAuth().then((value) {
      basic = value;
    });
    var headers = {
      'Cookie': 'LoggedinLanguage=en-US; LoggedinLanguage=en-US; LoggedinLanguage=en-US',
      'mac': mac,
      'Authorization': basic,
    };
    var request = http.Request('GET', Uri.parse(
        '${ApiUrls.getRequesterLog}/$mac'));

    request.headers.addAll(headers);

    try {
      http.StreamedResponse response = await request.send();
      String res = await response.stream.bytesToString();
      debugPrint("${request.url}");
      debugPrint(request.body);
      if (response.statusCode == 200) {
        debugPrint(res);
        return GetRequesterLog.fromJson(json.decode(res));
      }
      else {
        debugPrint(response.reasonPhrase);
        debugPrint(res);
        return GetRequesterLog.fromJson(json.decode(res));
      }
    } on Exception catch (e) {
      return GetRequesterLog(isSuccess: false);
    }
  }
  Future<PersonInfoModel> getAuthorizedDriver(idNumber)async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    String token = shared.getString("token")??"";
    String actionEntry = "${shared.getInt("actionEntry")??1}";
    String username = shared.getString("username")??"";
    String gateID = "${shared.getInt("gateZoneId")??1}";
    String basic = "";
    await AuthRepository().getBasicAuth().then((value) {
      basic = value;
    });
    var headers = {
      'lang': appLanguage.toUpperCase(),
      'mac': mac,
      'Token': token,
      'Authorization': basic,
    };
    var request = http.Request('GET', Uri.parse('${ApiUrls.getRequesterInformation}/$actionEntry/$mac/$idNumber/0/$username/$gateID/false/true'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    String res = await response.stream.bytesToString();
    debugPrint("${request.url}");

    if (response.statusCode == 200) {
      debugPrint(res);
      return PersonInfoModel.fromJson(json.decode(res));
    }
    else {
      debugPrint(response.reasonPhrase);
      debugPrint(res);
      return PersonInfoModel.fromJson(json.decode(res));
    }
  }
}