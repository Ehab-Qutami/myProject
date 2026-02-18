import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../constants/api_urls.dart';
import '../main.dart';
import '../model/login_model.dart';
import 'package:http/http.dart' as http;

import '../utils/local_storage/local_storage.dart';

class AuthRepository {

  Future<String> getBasicAuth() async {
    String basic;
    String? name;
    String? pass;
    Get.lazyPut(() => LocalStorage());
   await Get.find<LocalStorage>().fetchUsername().then((value) {
     name = value;
  });
  await Get.find<LocalStorage>().fetchPassword().then((value) {
  pass = value;
  });
  basic = 'Basic ${base64.encode(utf8.encode('$name:$pass'))}';
  debugPrint(basic);
    return basic;
}

Future<LoginModel> login(username,password) async {
  var headers = {
    'Accept': 'application/json',
    'mac': mac,
    'lang': appLanguage.toUpperCase(),
    'Content-Type': 'application/json',
  };
  var request = http.Request('POST', Uri.parse(ApiUrls.authLogin));
  request.body = json.encode({
    "UserName": "$username",
    "Password": "$password"
  });
  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();

  String res = await response.stream.bytesToString();

  if (response.statusCode == 200) {
    debugPrint(res);
    return LoginModel.fromJson(json.decode(res));
  }
  else {
    debugPrint(response.reasonPhrase);
    debugPrint(res);
  return LoginModel.fromJson(json.decode(res));
  }
}
}