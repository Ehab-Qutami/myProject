import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PasswordController extends GetxController{
  String current = "";
  final formKey = GlobalKey<FormState>();
  TextEditingController passwordController = TextEditingController();
  bool obscure = true;
  FocusNode passwordFocus = FocusNode();
  TextEditingController newPasswordController = TextEditingController();
  bool newObscure = true;
  FocusNode newPasswordFocus = FocusNode();
  TextEditingController rePasswordController = TextEditingController();
  bool reObscure = true;
  FocusNode rePasswordFocus = FocusNode();

   getCurrent() async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    current = shared.getString("password")??"";
    update();
  }
  @override
  void onInit() {
    getCurrent();
    super.onInit();
  }
}
