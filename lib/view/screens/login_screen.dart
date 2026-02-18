import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:mtm_new_design/view/screens/splash_screen.dart';
import 'package:page_animation_transition/animations/right_to_left_transition.dart';
import 'package:page_animation_transition/page_animation_transition.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../constants/app_colors.dart';
import '../../controller/login_controller.dart';
import '../../controller/settings_controller.dart';
import '../../helper/helper.dart';
import '../../main.dart';
import '../../repository/auth_repository.dart';
import '../../utils/local_storage/local_storage.dart';
import '../widgets/animation_logo.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AppColors appColors = AppColors();
    return GetBuilder<LoginController>(
      init: LoginController(),
      builder: (controller) {
        return Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: appColors.isLight
              ? const Color(0xFFF1F5F9)
              : const Color(0xff121212),
          body: Container(
            height: double.infinity,
            decoration: appColors.isLight
                ? const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white,
                        Color(0xFFE0E7FF),
                      ],
                    ),
                  )
                : null,
            child: LayoutBuilder(builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  MediaQuery.of(context).viewInsets.bottom + 20,
                ),
                child: AnimationLimiter(
                  child: Column(
                    children: AnimationConfiguration.toStaggeredList(
                      duration: const Duration(milliseconds: 600),
                      childAnimationBuilder: (widget) => SlideAnimation(
                        verticalOffset: 50.0,
                        child: FadeInAnimation(child: widget),
                      ),
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            const AnimatedLogo(),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Column(
                                    children: [
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: InkWell(
                                          onTap: () async {
                                            SharedPreferences shared =
                                                await SharedPreferences
                                                    .getInstance();
                                            if (themeMode == "light") {
                                              themeMode = "dark";
                                              Get.changeThemeMode(
                                                  ThemeMode.dark);
                                            } else {
                                              themeMode = "light";
                                              Get.changeThemeMode(
                                                  ThemeMode.light);
                                            }
                                            await shared.setString(
                                                "themeMode", themeMode);
                                            Get.appUpdate();
                                            Get.offAll(const SplashScreen());
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: appColors.cardBg,
                                              boxShadow: [
                                                BoxShadow(
                                                  color: themeMode == "light"
                                                      ? AppColors.buttonBlue
                                                          .withValues(
                                                              alpha: 0.25)
                                                      : AppColors.white
                                                          .withValues(
                                                              alpha: 0.25),
                                                  blurRadius: 10,
                                                  offset: const Offset(0, 4),
                                                )
                                              ],
                                            ),
                                            child: Icon(
                                              themeMode == "light"
                                                  ? Icons.dark_mode_outlined
                                                  : Icons.light_mode_outlined,
                                              color: appColors.textColorLogin,
                                              size: Get.width < 600 ? 22 : 30,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: Get.width < 600 ? 10 : 20,
                                      ),
                              PopupMenuButton(
                                initialValue: appLanguage,
                                offset: const Offset(0, 45),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                itemBuilder: (context) => [
                                  PopupMenuItem(
                                    value: 'ar',
                                    onTap: () async {
                                      SharedPreferences shared =
                                      await SharedPreferences.getInstance();
                                      appLanguage = "ar";
                                      shared.setString("appLanguage", appLanguage);
                                      Get.updateLocale(const Locale("ar"));
                                    },
                                    child: Row(
                                      children:  [
                                        const Text("🇸🇦"),
                                        const SizedBox(width: 8),
                                        Text("Arabic".tr),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'en',
                                    onTap: () async {
                                      SharedPreferences shared =
                                      await SharedPreferences.getInstance();
                                      appLanguage = "en";
                                      shared.setString("appLanguage", appLanguage);
                                      Get.updateLocale(const Locale("en"));
                                    },
                                    child:  Row(
                                      children: [
                                        const Text("🇬🇧"),
                                        const SizedBox(width: 8),
                                        Text("English".tr),
                                      ],
                                    ),
                                  ),
                                ],
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: appColors.cardBg,
                                    boxShadow: [
                                      BoxShadow(
                                        color: themeMode == "light"
                                            ? AppColors.buttonBlue.withValues(alpha: 0.25)
                                            : AppColors.white.withValues(alpha: 0.25),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.language,
                                    color: appColors.textColorLogin,
                                    size: Get.width < 600 ? 22 : 30,
                                  ),
                                ),
                              ),

                              ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: Get.width < 600 ? 25 : 45),
                        Text(
                          "قوة السيف الأجرب",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: appColors.textColorLogin,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: Get.width < 600 ? 10 : 40),
                        Align(
                          alignment: Alignment.center,
                          child: Container(
                            width: Get.width < 600 ? double.infinity : 600,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 30),
                            decoration: BoxDecoration(
                              color: appColors.cardBg,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.08),
                                  blurRadius: 24,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Please Enter Username and Password".tr,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: appColors.subtitleColor
                                        .withValues(alpha: 0.8),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 30),
                                Form(
                                  key: controller.formKey,
                                  child: Column(
                                    children: [
                                      TextFormField(
                                        controller:
                                            controller.usernameController,
                                        focusNode: controller.emailFocus,
                                        textInputAction: TextInputAction.next,
                                        style: TextStyle(
                                            color: appColors.textColorLogin),
                                        decoration: InputDecoration(
                                          label: Text("Username".tr),
                                          labelStyle: TextStyle(
                                              color: appColors.subtitleColor),
                                          filled: true,
                                          fillColor: appColors.inputFill,
                                          prefixIcon: Icon(Icons.person_outline,
                                              color: appColors.inputIconColor),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            borderSide: BorderSide(
                                                color: themeMode == "light"
                                                    ? AppColors.buttonBlue
                                                        .withValues(alpha: 0.5)
                                                    : AppColors.white,
                                                width: 1.5),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            borderSide: BorderSide(
                                                color: themeMode == "light"
                                                    ? AppColors.buttonBlue
                                                        .withValues(alpha: 0.5)
                                                    : AppColors.white,
                                                width: 1.5),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            borderSide: BorderSide(
                                                color: themeMode == "light"
                                                    ? AppColors.buttonBlue
                                                        .withValues(alpha: 0.5)
                                                    : AppColors.white,
                                                width: 1.5),
                                          ),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  vertical: 18, horizontal: 20),
                                        ),
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return "● username can't be empty"
                                                .tr;
                                          }
                                          return null;
                                        },
                                      ),
                                      const SizedBox(height: 20),

                                      // Password Input
                                      TextFormField(
                                        controller:
                                            controller.passwordController,
                                        focusNode: controller.passwordFocus,
                                        obscureText: controller.obscure,
                                        textInputAction: TextInputAction.done,
                                        style: TextStyle(
                                            color: appColors.textColorLogin,
                                            fontFamily: 'Almarai'),
                                        decoration: InputDecoration(
                                          label: Text("Password".tr),
                                          labelStyle: TextStyle(
                                              color: appColors.subtitleColor),
                                          filled: true,
                                          fillColor: appColors.inputFill,
                                          prefixIcon: Icon(Icons.lock_outline,
                                              color: appColors.inputIconColor),
                                          suffixIcon: InkWell(
                                            onTap: () {
                                              controller.obscure =
                                                  !controller.obscure;
                                              controller.update();
                                            },
                                            child: Icon(
                                              controller.obscure
                                                  ? Icons
                                                      .visibility_off_outlined
                                                  : Icons.visibility_outlined,
                                              color: appColors.inputIconColor,
                                            ),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            borderSide: BorderSide(
                                                color: themeMode == "light"
                                                    ? AppColors.buttonBlue
                                                        .withValues(alpha: 0.5)
                                                    : AppColors.white,
                                                width: 1.5),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            borderSide: BorderSide(
                                                color: themeMode == "light"
                                                    ? AppColors.buttonBlue
                                                        .withValues(alpha: 0.5)
                                                    : AppColors.white,
                                                width: 1.5),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            borderSide: BorderSide(
                                                color: themeMode == "light"
                                                    ? AppColors.buttonBlue
                                                        .withValues(alpha: 0.5)
                                                    : AppColors.white,
                                                width: 1.5),
                                          ),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  vertical: 18, horizontal: 20),
                                        ),
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return "● Password can't be empty"
                                                .tr;
                                          }
                                          return null;
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 15),
                                SizedBox(
                                  width: double.infinity,
                                  height: 55,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                        loginAction(
                                          context,
                                          controller,
                                          storageController: Get.find<
                                              LocalStorage>(),
                                        );
                                    },

                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: themeMode == "light"
                                          ? AppColors.buttonBlue
                                          : AppColors.gary,
                                      foregroundColor: Colors.white,
                                      elevation: 5,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      shadowColor: themeMode == "light"
                                          ? AppColors.buttonBlue
                                              .withValues(alpha: 0.4)
                                          : AppColors.gary,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Login".tr,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        const Icon(
                                            Icons.arrow_forward_ios_outlined,
                                            size: 20),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }

  Future<void> loginAction(BuildContext context, LoginController controller,
      {required LocalStorage storageController}) async {
    if (controller.formKey.currentState!.validate()) {
      if (controller.usernameController.text == "super_Admin" &&
          controller.passwordController.text == "Signals@123") {
        Get.lazyPut(() => SettingsController());
        await Get.find<SettingsController>()
            .getOrCreateDeviceUniqueId()
            .then((value) async {
          final helper = HelperWidgets();
          await helper.showErrorPopupID("Device ID", value);
        });
        return;
      }

      Get.lazyPut(() => LocalStorage());
      await controller.readFile();
      HelperWidgets.loading();
      if (ip != "") {
        try {
          await AuthRepository()
              .login(
            controller.usernameController.text,
            controller.passwordController.text,
          )
              .then((value) {
            Get.back();
            if (value.isSuccess == true) {
              var regExp = RegExp(r"[\w-]+");
              if (regExp
                      .allMatches(controller.usernameController.text)
                      .length ==
                  1) {
                storageController.saveUsernameAndPass(
                  controller.usernameController.text.removeAllWhitespace,
                  controller.passwordController.text,
                );
              } else {
                storageController.saveUsernameAndPass(
                  controller.usernameController.text,
                  controller.passwordController.text,
                );
              }
              storageController.saveUserToken(value.result?.token ?? "");
              storageController.saveRememberMeStatus(controller.rememberMe);

              isAdmin = value.result?.isAdmin ?? false;
              Navigator.of(Get.context!).pushReplacement(
                PageAnimationTransition(
                  page: const HomeScreen(),
                  pageAnimationType: RightToLeftTransition(),
                ),
              );
            } else {
              if (value.validations != null) {
                HelperWidgets().showErrorPopup(
                  "#${value.validations?.first.code ?? ""}",
                  value.validations?.first.message ?? "",
                );
              }
            }
          });
        }on Exception catch (error, stack) {
          FirebaseCrashlytics.instance.setCustomKey("user_email_hash" ,
            controller.usernameController.text,
          );

          FirebaseCrashlytics.instance.recordError(
            error,
            stack,
            reason: "on login process"
          );
          Get.back();
          HelperWidgets().showErrorPopup("", error.toString());
        }
      } else {
        HelperWidgets().showErrorPopup(
          "#003",
          "Please check application settings from system manager".tr,
        );
      }
    }
  }
}
