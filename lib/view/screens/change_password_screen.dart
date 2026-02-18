import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../controller/password_controller.dart';
import '../../main.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
   return GetBuilder<PasswordController>(
     init: PasswordController(),
       builder:(controller){
         return Scaffold(
           body: Container(
             decoration: const BoxDecoration(
               gradient: LinearGradient(
                   colors: [
                     Color(0xA600458e),
                     Color(0xff121b67),
                   ],
                   begin: FractionalOffset(0.0, 0.0),
                   end: FractionalOffset(1.0, 0.0),
                   tileMode: TileMode.clamp
               ),
             ),
             child: Column(
               children: [
                 SizedBox(
                   height: Get.height * .12,
                   child: Padding(
                     padding: const EdgeInsets.all(8.0),
                     child: Row(
                       children: [
                         InkWell(
                           onTap: (){
                             Get.back();
                           },
                           child: Container(
                             decoration: BoxDecoration(
                               shape: BoxShape.circle,
                               color: Theme.of(context).scaffoldBackgroundColor,
                               boxShadow:  [
                                 BoxShadow(
                                     color: AppColors.iconColor.withOpacity(.1),
                                     offset: const Offset(0, 3),
                                     blurRadius: 4,
                                     spreadRadius: 1
                                 ),
                               ],
                             ),
                             child: CircleAvatar(
                               backgroundColor: Colors.transparent,
                               child: Padding(
                                 padding: appLanguage == "ar"?
                                 const EdgeInsets.only(right: 8.0):
                                 const EdgeInsets.only(left: 8.0),
                                 child: Icon(
                                   Icons.arrow_back_ios,
                                   color: AppColors.iconColor,
                                 ),
                               ),
                             ),
                           ),
                         ),
                       ],
                     ),
                   ),
                 ),
                 Expanded(
                     child: Container(
                       decoration: BoxDecoration(
                           color: Theme.of(context).scaffoldBackgroundColor,
                           borderRadius: const BorderRadius.only(
                             topRight: Radius.circular(25),
                             topLeft: Radius.circular(25),
                           )
                       ),
                       child: Form(
                         key: controller.formKey,
                         child: SingleChildScrollView(
                           keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                           child: Column(
                             children: [
                               Padding(
                                 padding: const EdgeInsets.all(15),
                                 child: Row(
                                   mainAxisAlignment: MainAxisAlignment.center,
                                   children: [
                                     Text(
                                       "Change password".tr,
                                       style: TextStyle(
                                         color: AppColors.iconColor,
                                         fontWeight: FontWeight.bold,
                                         fontSize: 20,
                                       ),
                                     ),
                                   ],
                                 ),
                               ),
                               Image.asset(
                                 "assets/password.gif",
                                 height: Get.height * .19,
                                 width: Get.height * .23,
                               ),
                               Padding(
                                 padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                                 child: TextFormField(
                                   controller: controller.passwordController,
                                   focusNode: controller.passwordFocus,
                                   keyboardType: TextInputType.text,
                                   textInputAction: TextInputAction.next,
                                   obscureText: controller.obscure,
                                   onTapOutside: (v){
                                     controller.passwordFocus.unfocus();
                                   },
                                   decoration:  InputDecoration(
                                     fillColor: themeMode == "light"?
                                     AppColors.containerColor:
                                     AppColors.darkContainerColor,
                                     labelText: "Current password".tr,
                                     labelStyle:  TextStyle(
                                         height: 1.3,
                                         color: AppColors.paragraphColor
                                     ),
                                     floatingLabelStyle: const TextStyle(
                                       fontSize: 16,
                                       fontWeight: FontWeight.bold,
                                     ),
                                     hintText: "".tr,
                                     hintStyle: TextStyle(
                                         height: 1.3,
                                         color: AppColors.paragraphColor
                                     ),
                                     filled: true,
                                     border: OutlineInputBorder(
                                         borderSide: BorderSide.none,
                                         borderRadius: BorderRadius.circular(8)
                                     ),
                                     focusedBorder: OutlineInputBorder(
                                         borderSide: const BorderSide(color: AppColors.mainColor),
                                         borderRadius: BorderRadius.circular(8)
                                     ),
                                     prefixIcon:  Icon(
                                       Icons.lock_outline,
                                       size: 25,
                                       color: controller.passwordFocus.hasPrimaryFocus?
                                       AppColors.mainColor:AppColors.iconColor,
                                     ),
                                     suffixIcon: controller.obscure?
                                     InkWell(
                                       onTap: (){
                                         controller.obscure = !controller.obscure;
                                         controller.update();
                                       },
                                       child:  Icon(
                                         Icons.visibility,
                                         size: 25,
                                         color: controller.passwordFocus.hasPrimaryFocus?
                                         AppColors.mainColor:AppColors.iconColor,
                                       ),
                                     ):
                                     InkWell(
                                       onTap: (){
                                         controller.obscure = !controller.obscure;
                                         controller.update();
                                       },
                                       child:  Icon(
                                         Icons.visibility_off,
                                         size: 25,
                                         color: controller.passwordFocus.hasPrimaryFocus?
                                         AppColors.mainColor:AppColors.iconColor,
                                       ),
                                     ),
                                     contentPadding: const EdgeInsets.all(16),
                                   ),
                                   validator: (value){
                                     if(value!.isEmpty){
                                       return "● Password can't be empty".tr;
                                     }else if(controller.current != "" && value != controller.current){
                                       return "● Password wrong".tr;
                                     }
                                     else{
                                       return null;
                                     }
                                   },
                                 ),
                               ),
                               Padding(
                                 padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                                 child: TextFormField(
                                   controller: controller.newPasswordController,
                                   focusNode: controller.newPasswordFocus,
                                   keyboardType: TextInputType.text,
                                   textInputAction: TextInputAction.next,
                                   obscureText: controller.newObscure,
                                   decoration:  InputDecoration(
                                     fillColor: themeMode == "light"?
                                     AppColors.containerColor:
                                     AppColors.darkContainerColor,
                                     labelText: "New password".tr,
                                     labelStyle:  TextStyle(
                                         height: 1.3,
                                         color: AppColors.paragraphColor
                                     ),
                                     floatingLabelStyle: const TextStyle(
                                       fontSize: 16,
                                       fontWeight: FontWeight.bold,
                                     ),
                                     hintText: "".tr,
                                     hintStyle: TextStyle(
                                         height: 1.3,
                                         color: AppColors.paragraphColor
                                     ),
                                     filled: true,
                                     border: OutlineInputBorder(
                                         borderSide: BorderSide.none,
                                         borderRadius: BorderRadius.circular(8)
                                     ),
                                     focusedBorder: OutlineInputBorder(
                                         borderSide: const BorderSide(color: AppColors.mainColor),
                                         borderRadius: BorderRadius.circular(8)
                                     ),
                                     prefixIcon:  Icon(
                                       Icons.lock_outline,
                                       size: 25,
                                       color: controller.newPasswordFocus.hasPrimaryFocus?
                                       AppColors.mainColor:AppColors.iconColor,
                                     ),
                                     suffixIcon: controller.newObscure?
                                     InkWell(
                                       onTap: (){
                                         controller.newObscure = !controller.newObscure;
                                         controller.update();
                                       },
                                       child:  Icon(
                                         Icons.visibility,
                                         size: 25,
                                         color: controller.newPasswordFocus.hasPrimaryFocus?
                                         AppColors.mainColor:AppColors.iconColor,
                                       ),
                                     ):
                                     InkWell(
                                       onTap: (){
                                         controller.newObscure = !controller.newObscure;
                                         controller.update();
                                       },
                                       child:  Icon(
                                         Icons.visibility_off,
                                         size: 25,
                                         color: controller.newPasswordFocus.hasPrimaryFocus?
                                         AppColors.mainColor:AppColors.iconColor,
                                       ),
                                     ),
                                     contentPadding: const EdgeInsets.all(16),
                                   ),
                                   validator: (value){
                                     if(value!.isEmpty){
                                       return "● Password can't be empty".tr;
                                     }else{
                                       return null;
                                     }
                                   },
                                 ),
                               ),
                               Padding(
                                 padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                                 child: TextFormField(
                                   controller: controller.rePasswordController,
                                   focusNode: controller.rePasswordFocus,
                                   keyboardType: TextInputType.text,
                                   textInputAction: TextInputAction.done,
                                   obscureText: controller.reObscure,
                                   decoration:  InputDecoration(
                                     fillColor: themeMode == "light"?
                                     AppColors.containerColor:
                                     AppColors.darkContainerColor,
                                     labelText: "Confirm password".tr,
                                     labelStyle:  TextStyle(
                                         height: 1.3,
                                         color: AppColors.paragraphColor
                                     ),
                                     floatingLabelStyle: const TextStyle(
                                       fontSize: 16,
                                       fontWeight: FontWeight.bold,
                                     ),
                                     hintText: "".tr,
                                     hintStyle: TextStyle(
                                         height: 1.3,
                                         color: AppColors.paragraphColor
                                     ),
                                     filled: true,
                                     border: OutlineInputBorder(
                                         borderSide: BorderSide.none,
                                         borderRadius: BorderRadius.circular(8)
                                     ),
                                     focusedBorder: OutlineInputBorder(
                                         borderSide: const BorderSide(color: AppColors.mainColor),
                                         borderRadius: BorderRadius.circular(8)
                                     ),
                                     prefixIcon:  Icon(
                                       Icons.lock_outline,
                                       size: 25,
                                       color: controller.rePasswordFocus.hasPrimaryFocus?
                                       AppColors.mainColor:AppColors.iconColor,
                                     ),
                                     suffixIcon: controller.reObscure?
                                     InkWell(
                                       onTap: (){
                                         controller.reObscure = !controller.reObscure;
                                         controller.update();
                                       },
                                       child:  Icon(
                                         Icons.visibility,
                                         size: 25,
                                         color: controller.rePasswordFocus.hasPrimaryFocus?
                                         AppColors.mainColor:AppColors.iconColor,
                                       ),
                                     ):
                                     InkWell(
                                       onTap: (){
                                         controller.reObscure = !controller.reObscure;
                                         controller.update();
                                       },
                                       child:  Icon(
                                         Icons.visibility_off,
                                         size: 25,
                                         color: controller.rePasswordFocus.hasPrimaryFocus?
                                         AppColors.mainColor:AppColors.iconColor,
                                       ),
                                     ),
                                     contentPadding: const EdgeInsets.all(16),
                                   ),
                                   validator: (value){
                                     if(value!.isEmpty){
                                       return "● Password can't be empty".tr;
                                     }else if(value != controller.newPasswordController.text){
                                       return "● Password does not match".tr;
                                     }
                                     else{
                                       return null;
                                     }
                                   },
                                 ),
                               ),
                               SizedBox(height: Get.height *.05,),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.center,
                                 children: [
                                   InkWell(
                                     onTap: (){
                                       if(controller.formKey.currentState!.validate()){

                                       }
                                     },
                                     child: Container(
                                       decoration: BoxDecoration(
                                           color: AppColors.mainColor,
                                           gradient: const LinearGradient(
                                               colors: [
                                                 Color(0xff121b67),
                                                 Color(0xA600458e),
                                               ],
                                               begin: FractionalOffset(0.0, 0.0),
                                               end: FractionalOffset(1.0, 0.0),
                                               tileMode: TileMode.clamp
                                           ),
                                           borderRadius: BorderRadius.circular(10)
                                       ),
                                       child: Padding(
                                         padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 90),
                                         child: Text(
                                           "Save".tr,
                                           textAlign: TextAlign.center,
                                           style: const TextStyle(
                                               fontSize: 20,
                                               fontWeight: FontWeight.bold,
                                               color: Colors.white
                                           ),
                                         ),
                                       ),
                                     ),
                                   ),
                                 ],
                               ),
                             ],
                           ),
                         ),
                       ),
                     )
                 )
               ],
             ),
           ),
         );
       }
   );
  }
}
