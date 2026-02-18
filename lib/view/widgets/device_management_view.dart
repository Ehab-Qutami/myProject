import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';
import 'package:vibration/vibration.dart';

import '../../constants/api_urls.dart';
import '../../constants/app_colors.dart';
import '../../controller/company_devices_controller.dart';
import '../../main.dart';
import 'animation_logo.dart';

class DeviceManagementView extends StatelessWidget {
  final String appBarTitle;
  final String searchTitle;
  final String searchSubtitle;
  final IconData searchIcon;
  final Widget? bottomActions;

  const DeviceManagementView({
    super.key,
    required this.appBarTitle,
    required this.searchTitle,
    required this.searchSubtitle,
    required this.searchIcon,
    this.bottomActions,
  });

  @override
  Widget build(BuildContext context) {
    final AppColors appColors = AppColors();
    return GetBuilder<CompanyDevicesController>(builder: (controller) {
      return Scaffold(
        backgroundColor: appColors.bgColor,
        appBar: controller.personInfo != null
            ? AppBar(
                elevation: 0,
                backgroundColor: Colors.transparent,
                flexibleSpace: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF43A047),
                        Color(0xFF66BB6A),
                      ],
                    ),
                  ),
                ),
                leading: InkWell(
                  borderRadius: BorderRadius.circular(30),
                  onTap: () => Get.back(),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    color: AppColors.white,
                    size: Get.width < 600 ? 20 : 30,
                  ),
                ),
                title: Text(
                  appBarTitle,
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: Get.width < 600 ? 20 : 25,
                    letterSpacing: 0.3,
                  ),
                ),
                centerTitle: true,
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Image.asset(
                          "assets/identity1234.png",
                          color: Colors.white,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : AppBar(
                backgroundColor: appColors.cardBg,
                elevation: 0,
                leading: InkWell(
                  onTap: () => Get.back(),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    color: themeMode == "light"
                        ? Get.currentRoute == "/EntryCompaniesDevices"
                            ? AppColors.activeColor
                            : Get.currentRoute == "/ExitCompaniesDevices"
                                ? AppColors.red
                                : const Color(0xFF15449C)
                        : AppColors.white,
                    size: Get.width < 600 ? 20 : 30,
                  ),
                ),
                title: Text(
                  appBarTitle,
                  style: TextStyle(
                    color: themeMode == "light"
                        ? Get.currentRoute == "/EntryCompaniesDevices"
                            ? AppColors.activeColor
                            : Get.currentRoute == "/ExitCompaniesDevices"
                                ? AppColors.red
                                : const Color(0xFF15449C)
                        : AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: Get.width < 600 ? 20 : 25,
                  ),
                ),
                centerTitle: true,
              ),
        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,///////////
            padding: EdgeInsets.zero,
            child: controller.personInfo == null
                ? Padding(
                    padding: const EdgeInsets.all(20),
                    child: _buildSearchState(
                        controller,
                        appColors.isLight,
                        appColors.cardBg,
                        appColors.textColors,
                        AppColors.primaryColor),
                  )
                : _buildProfileState(
                    context,
                    controller,
                    appColors.isLight,
                    appColors.cardBg,
                    appColors.textColors,
                    appColors.textColors,
                    AppColors.primaryColor,
                    AppColors.accentColor),
          ),
        ),
      );
    });
  }

  Widget _buildSearchState(CompanyDevicesController controller, bool isLight,
      Color cardBg, Color textColor, Color primaryColor) {
    return AnimationLimiter(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: AnimationConfiguration.toStaggeredList(
          duration: const Duration(milliseconds: 600),
          childAnimationBuilder: (widget) => SlideAnimation(
            verticalOffset: -50.0,
            child: FadeInAnimation(child: widget),
          ),
          children: [
            SizedBox(height: Get.height * 0.1),
            FloatingAnimatedIcon(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: themeMode == "light"
                          ? Get.currentRoute == "/EntryCompaniesDevices"
                              ? AppColors.activeColor.withValues(alpha: 0.1)
                              : Get.currentRoute == "/ExitCompaniesDevices"
                                  ? AppColors.red.withValues(alpha: 0.1)
                                  : primaryColor.withValues(alpha: 0.1)
                          : AppColors.white.withValues(alpha: 0.1),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Icon(
                  searchIcon,
                  size: 80,
                  color: themeMode == "light"
                      ? Get.currentRoute == "/EntryCompaniesDevices"
                          ? AppColors.activeColor
                          : Get.currentRoute == "/ExitCompaniesDevices"
                              ? AppColors.red
                              : const Color(0xFF15449C)
                      : AppColors.blockedColor,
                ),
              ),
            ),
            const SizedBox(height: 40),
            Text(
              searchTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold, color: textColor),
            ),
            const SizedBox(height: 10),
            Text(
              searchSubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 16,
                  color: isLight ? Colors.grey : Colors.grey.shade400),
            ),
            const SizedBox(height: 40),
            Container(
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: Get.currentRoute == "/EntryCompaniesDevices"
                          ? AppColors.activeColor.withValues(alpha: 0.03)
                          : Get.currentRoute == "/ExitCompaniesDevices"
                              ? AppColors.red.withValues(alpha: 0.03)
                              : Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.barcodeController,
                    textInputAction: TextInputAction.search,
                    style: TextStyle(color: textColor, fontSize: 16),
                    onFieldSubmitted: (val) =>
                        _handleSearch(Get.context!, controller, primaryColor),
                    decoration: InputDecoration(
                      label: Text("ID Number or Job Number".tr),
                      labelStyle: TextStyle(color: Colors.grey.shade400),
                      prefixIcon: Icon(
                        Icons.search,
                        color: themeMode == "light"
                            ? Get.currentRoute == "/EntryCompaniesDevices"
                                ? AppColors.activeColor
                                : Get.currentRoute == "/ExitCompaniesDevices"
                                    ? AppColors.red
                                    : const Color(0xFF15449C)
                            : AppColors.white,
                      ),
                      suffixIcon: controller.barcodeController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close, color: Colors.grey),
                              onPressed: () =>
                                  controller.barcodeController.clear(),
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                            color: themeMode == "light"
                                ? Get.currentRoute == "/EntryCompaniesDevices"
                                    ? AppColors.activeColor
                                    : Get.currentRoute ==
                                            "/ExitCompaniesDevices"
                                        ? AppColors.red
                                        : AppColors.buttonBlue
                                            .withValues(alpha: 0.5)
                                : AppColors.white,
                            width: 1.5),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                            color: themeMode == "light"
                                ? Get.currentRoute == "/EntryCompaniesDevices"
                                    ? AppColors.activeColor
                                    : Get.currentRoute ==
                                            "/ExitCompaniesDevices"
                                        ? AppColors.red
                                        : AppColors.buttonBlue
                                            .withValues(alpha: 0.5)
                                : AppColors.white,
                            width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(
                            color: themeMode == "light"
                                ? Get.currentRoute == "/EntryCompaniesDevices"
                                    ? AppColors.activeColor
                                    : Get.currentRoute ==
                                            "/ExitCompaniesDevices"
                                        ? AppColors.red
                                        : AppColors.buttonBlue
                                            .withValues(alpha: 0.5)
                                : AppColors.white,
                            width: 1.5),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 16),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () =>
                    _handleSearch(Get.context!, controller, primaryColor),
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeMode == "light"
                      ? Get.currentRoute == "/EntryCompaniesDevices"
                          ? AppColors.activeColor
                          : Get.currentRoute == "/ExitCompaniesDevices"
                              ? AppColors.red
                              : primaryColor
                      : AppColors.gary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 4,
                ),
                child: Text(
                  "Search".tr,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileState(
      BuildContext context,
      CompanyDevicesController controller,
      bool isLight,
      Color cardBg,
      Color textColor,
      Color subTextColor,
      Color primaryColor,
      Color accentColor) {
    return AnimationLimiter(
      child: Column(
        children: AnimationConfiguration.toStaggeredList(
          duration: const Duration(milliseconds: 600),
          childAnimationBuilder: (widget) => SlideAnimation(
            verticalOffset: -50.0,
            child: FadeInAnimation(child: widget),
          ),
          children: [
            _buildHeroHeader(context, controller, primaryColor),
            _buildInfoCard(
              title: "Person Information".tr,
              icon: Icons.badge_outlined,
              accentColor: themeMode == "light"
                  ? accentColor
                  : AppColors.gray.withValues(alpha: 0.13),
              primaryColor: themeMode == "light"
                  ? Get.currentRoute == "/EntryCompaniesDevices"
                      ? AppColors.activeColor
                      : Get.currentRoute == "/ExitCompaniesDevices"
                          ? AppColors.red
                          : AppColors.buttonBlue
                  : AppColors.white,
              cardBg: cardBg,
              child: Column(
                children: [
                  _buildInfoRow(controller.personInfo?.idNumber ?? "-",
                      "Id Number".tr, Icons.badge, subTextColor, textColor),
                  const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Divider()),
                  (Get.currentRoute == "/OperationDevices" &&
                      (controller.personInfo?.functionalNumber?.isNotEmpty ?? false))
                      ? Column(
                    children: [
                      _buildInfoRow(
                        controller.personInfo!.functionalNumber!,
                        "Job Number".tr,
                        Icons.work_outline,
                        subTextColor,
                        textColor,
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Divider(),
                      ),
                    ],
                  )
                      : const SizedBox.shrink(),

                  _buildInfoRow(controller.personInfo?.nationalityName ?? "-",
                      "Nationality".tr, LucideIcons.globe, subTextColor, textColor),
                ],
              ),
            ).paddingSymmetric(horizontal: 20),
            const SizedBox(height: 20),
            _buildDevicesSectionHeader(textColor, primaryColor),
            const SizedBox(height: 15),
            _buildManualSearchInput(
                controller, cardBg, subTextColor, primaryColor),
            const SizedBox(height: 20),
            if (controller.devicesList.isNotEmpty)
              Text(
                  " ${"Number of Devices".tr}  ${controller.devicesList.length} ",
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            (controller.devicesList.isEmpty
                    ? Center(
                        child: Text(
                          "No Devices Added".tr,
                          style: TextStyle(
                            color: subTextColor,
                            fontSize: Get.width < 600 ? 16 : 24,
                          ),
                        ),
                      )
                    : AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        switchInCurve: Curves.easeOutBack,
                        switchOutCurve: Curves.easeIn,
                        transitionBuilder: (child, animation) {
                          return ScaleTransition(
                            scale: animation,
                            child: FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                          );
                        },
                        child: GridView.builder(
                          key: ValueKey(controller.devicesList.length),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: Get.width < 600 ? 1 : 2,
                            crossAxisSpacing: 30,
                            mainAxisSpacing: 15,
                            childAspectRatio: Get.width < 600 ? 1.4 : 1.5,
                          ),
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: controller.devicesList.length,
                          itemBuilder: (context, index) {
                            final device = controller.devicesList[index];
                            final bool isNew =
                                controller.lastAddedDeviceId == device;

                            return AnimationConfiguration.staggeredList(
                              position: index,
                              duration: const Duration(milliseconds: 375),
                              child: SlideAnimation(
                                verticalOffset: -50.0,
                                child: FadeInAnimation(
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 600),
                                    curve: Curves.easeOut,
                                    decoration: BoxDecoration(
                                      color: cardBg,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: isNew
                                            ? primaryColor
                                            : Colors.transparent,
                                        width: isNew ? 2 : 0,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: isNew
                                              ? primaryColor.withValues(
                                                  alpha: 0.35)
                                              : Colors.black.withValues(
                                                  alpha: isLight ? 0.05 : 0.2,
                                                ),
                                          blurRadius: isNew ? 25 : 10,
                                          spreadRadius: isNew ? 2 : 0,
                                        ),
                                      ],
                                    ),
                                    child: _buildDeviceCard(
                                      context,
                                      device,
                                      controller,
                                      cardBg,
                                      textColor,
                                      subTextColor,
                                      primaryColor,
                                      isLight,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ))
                .paddingSymmetric(horizontal: 20),
            const SizedBox(height: 20),
            if (controller.devicesList.isNotEmpty) ...[
              AnimationConfiguration.staggeredList(
                position: controller.devicesList.length,
                duration: const Duration(milliseconds: 375),
                child: SlideAnimation(
                  verticalOffset: -50.0,
                  child: FadeInAnimation(
                    child: _buildNoteInput(controller, cardBg, subTextColor)
                        .paddingSymmetric(horizontal: 20),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              if (bottomActions != null)
                AnimationConfiguration.staggeredList(
                  position: controller.devicesList.length + 1,
                  duration: const Duration(milliseconds: 375),
                  child: SlideAnimation(
                    verticalOffset: -50.0,
                    child: FadeInAnimation(
                      child: bottomActions!.paddingSymmetric(horizontal: 20),
                    ),
                  ),
                ),
            ],
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroHeader(BuildContext context,
      CompanyDevicesController controller, Color primaryColor) {
    return Container(
      height: Get.width < 600 ? 250 : 350,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF4CAF50),
        gradient: LinearGradient(
          colors: themeMode == "light"
              ? const [Color(0xFF4CAF50), Color(0xFFFFFFFF)]
              : const [Color(0xFF4CAF50), Color(0xFF1B2E24)],
          begin: Alignment.topRight,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: Get.width < 600 ? 320 : 600,
            height: Get.width < 600 ? 150 : 250,
            child: Stack(
              alignment: Alignment.center,
              children: [
                _buildAvatar(
                  imageUrl:
                      "${ApiUrls.personImagePath}/${controller.personInfo!.photo}",
                  isLeft: false,
                  onTap: () => _showFullImage(context,
                      "${ApiUrls.personImagePath}/${controller.personInfo!.photo}"),
                ),
                _buildAvatar(
                  imageUrl:
                      "${ApiUrls.idImagePath}/${controller.personInfo!.nationalIdPhoto}",
                  isLeft: true,
                  onTap: () => _showFullImage(context,
                      "${ApiUrls.idImagePath}/${controller.personInfo!.nationalIdPhoto}"),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Text(
            controller.personInfo?.fullName ?? "",
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: Get.width < 600 ? 25 : 35,
                fontWeight: FontWeight.bold,
                color: themeMode == "light"
                    ? AppColors.blockedColor
                    : AppColors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar({
    required String imageUrl,
    required bool isLeft,
    required VoidCallback onTap,
  }) {
    final double width = isLeft
        ? (Get.width < 600 ? 180 : 350) // عريضة
        : (Get.width < 600 ? 110 : 180); // مطاولة

    final double height =
        isLeft ? (Get.width < 600 ? 120 : 250) : (Get.width < 600 ? 120 : 250);

    return Positioned(
      left: isLeft ? null : 10,
      right: isLeft ? 10 : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: AppColors.white,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: imageUrl.contains("null") || imageUrl.contains("")
                    ? Container(
                        color: const Color(0xFFE8F5E9),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.person,
                          size: isLeft
                              ? (Get.width < 600 ? 45 : 65)
                              : (Get.width < 600 ? 50 : 80),
                          color: const Color(0xFF4CAF50),
                        ),
                      )
                    : Image.network(
                        imageUrl,
                        fit: BoxFit.fill,
                        filterQuality: FilterQuality.high,
                      ),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.30),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
      {required String title,
      required IconData icon,
      required Color accentColor,
      required Color primaryColor,
      required Color cardBg,
      required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 15,
              offset: const Offset(0, 5))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: TextStyle(
                      fontFamily: 'Almarai',
                      fontSize: Get.width < 600 ? 18 : 24,
                      fontWeight: FontWeight.bold,
                      color: themeMode == "light"
                          ? AppColors.blockedColor
                          : AppColors.white)),
              Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                      color: accentColor,
                      borderRadius: BorderRadius.circular(8)),
                  child: Icon(icon,
                      color: primaryColor, size: Get.width < 600 ? 20 : 26)),
            ],
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon,
      Color labelColor, Color valueColor) {
    return Row(
      children: [
        Icon(icon, size: Get.width < 600 ? 24 : 34, color: valueColor),
        const SizedBox(width: 8),
        Text(value,
            style: TextStyle(
                fontSize: Get.width < 600 ? 18 : 24,
                fontWeight: FontWeight.bold,
                color: valueColor)),
        const Spacer(),
        Text(label,
            style: TextStyle(
                fontSize: Get.width < 600 ? 16 : 24, color: labelColor)),
      ],
    );
  }

  Widget _buildDevicesSectionHeader(Color textColor, Color primaryColor) {
    return Row(
      children: [
        Container(
            height: Get.width < 600 ? 25 : 30,
            width: Get.width < 600 ? 4 : 6,
            decoration: BoxDecoration(
                color: themeMode == "light"
                    ? Get.currentRoute == "/EntryCompaniesDevices"
                        ? AppColors.activeColor
                        : Get.currentRoute == "/ExitCompaniesDevices"
                            ? AppColors.red
                            : primaryColor
                    : AppColors.white,
                borderRadius: BorderRadius.circular(4))),
        const SizedBox(width: 8),
        Text("Information Device".tr,
            style: TextStyle(
                fontFamily: 'Almarai',
                fontSize: Get.width < 600 ? 18 : 24,
                fontWeight: FontWeight.bold,
                color: textColor)),
      ],
    ).paddingSymmetric(horizontal: 20);
  }

  Widget _buildManualSearchInput(CompanyDevicesController controller,
      Color cardBg, Color subTextColor, Color primaryColor) {
    return Row(
      children: [
        const SizedBox(width: 10),
        Expanded(
          flex: 4,
          child: TextFormField(
            cursorOpacityAnimates: true,
            controller: controller.addManualDeviceController,
            onTap: () => controller.isManualInputActive = true,
            decoration: InputDecoration(
              filled: true,
              fillColor: themeMode == "light"
                  ? const Color(0xFFF8FAFC)
                  : const Color(0xFF3A3A3A),
              label: Text("Enter Device Number".tr),
              labelStyle: TextStyle(color: subTextColor),
              prefixIcon: Icon(
                Icons.search,
                color: themeMode == "light"
                    ? Get.currentRoute == "/EntryCompaniesDevices"
                        ? AppColors.activeColor
                        : Get.currentRoute == "/ExitCompaniesDevices"
                            ? AppColors.red
                            : const Color(0xFF15449C)
                    : AppColors.white,
              ),
              suffixIcon: controller.addManualDeviceController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey),
                      onPressed: () =>
                          controller.addManualDeviceController.clear(),
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(
                    color: themeMode == "light"
                        ? Get.currentRoute == "/EntryCompaniesDevices"
                            ? AppColors.activeColor
                            : Get.currentRoute == "/ExitCompaniesDevices"
                                ? AppColors.red
                                : AppColors.buttonBlue.withValues(alpha: 0.5)
                        : AppColors.white,
                    width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(
                    color: themeMode == "light"
                        ? Get.currentRoute == "/EntryCompaniesDevices"
                            ? AppColors.activeColor
                            : Get.currentRoute == "/ExitCompaniesDevices"
                                ? AppColors.red
                                : AppColors.buttonBlue.withValues(alpha: 0.5)
                        : AppColors.white,
                    width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide(
                    color: themeMode == "light"
                        ? Get.currentRoute == "/EntryCompaniesDevices"
                            ? AppColors.activeColor
                            : Get.currentRoute == "/ExitCompaniesDevices"
                                ? AppColors.red
                                : AppColors.buttonBlue.withValues(alpha: 0.5)
                        : AppColors.white,
                    width: 1.5),
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          flex: 2,
          child: ElevatedButton(
              onPressed: () {
                if (controller.addManualDeviceController.text
                    .trim()
                    .isNotEmpty) {
                  controller.addDevice(
                      controller.addManualDeviceController.text.trim());
                  controller.isManualInputActive = false;
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: themeMode == "light"
                    ? Get.currentRoute == "/EntryCompaniesDevices"
                        ? AppColors.activeColor
                        : Get.currentRoute == "/ExitCompaniesDevices"
                            ? AppColors.red
                            : AppColors.primaryColor
                    : AppColors.gary,
                foregroundColor: Colors.white,
                elevation: 5,
                fixedSize: const Size(30, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                shadowColor: themeMode == "light"
                    ? Get.currentRoute == "/EntryCompaniesDevices"
                        ? AppColors.activeColor
                        : Get.currentRoute == "/ExitCompaniesDevices"
                            ? AppColors.red
                            : AppColors.primaryColor
                    : AppColors.gary,
              ),
              child: Text("Search".tr,
                  style: TextStyle(
                    fontSize: Get.width < 600 ? 14 : 18,
                    fontWeight: FontWeight.bold,
                  ))),
        ),
      ],
    ).paddingSymmetric(horizontal: 12);
  }

  Widget _buildDeviceCard(
      BuildContext context,
      dynamic device,
      CompanyDevicesController controller,
      Color cardBg,
      Color textColor,
      Color subTextColor,
      Color primaryColor,
      bool isLight) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: device.isSelected && themeMode == "light"
                ? Get.currentRoute == "/EntryCompaniesDevices"
                    ? AppColors.activeColor
                    : Get.currentRoute == "/ExitCompaniesDevices"
                        ? AppColors.red
                        : primaryColor
                : device.isSelected && themeMode == "dark"
                    ? AppColors.white
                    : Colors.transparent,
            width: 1.5),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Transform.scale(
                scale: 1.2,
                child: Checkbox(
                  value: device.isSelected,
                  activeColor: themeMode == "light"
                      ? Get.currentRoute == "/EntryCompaniesDevices"
                          ? AppColors.activeColor
                          : Get.currentRoute == "/ExitCompaniesDevices"
                              ? AppColors.red
                              : AppColors.primaryColor
                      : AppColors.white,
                  checkColor: themeMode == "light"
                      ? AppColors.white
                      : AppColors.blockedColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5)),
                  onChanged: (val) {
                    device.isSelected = val!;
                    controller.update();
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Row(
                  children: [
                    Column(
                      children: [
                        Text("Choose This Device".tr,
                            style: TextStyle(
                                fontFamily: 'Almarai',
                                fontSize: Get.width < 600 ? 16 : 20,
                                fontWeight: FontWeight.bold,
                                color: textColor)),
                        Get.currentRoute == "/OperationDevices"
                            ? Text(
                                "اخر حالة للجهاز : ${device.lastTransactionType == 1 ? "استلام" : device.lastTransactionType == 2 ? "تسليم" : "لا يوجد "}",
                                style: TextStyle(
                                    fontFamily: 'Almarai',
                                    fontSize: 14,
                                    color: textColor))
                            : Container()
                      ],
                    ),
                    const Spacer(),
                    Icon(
                      LucideIcons.smartphone,
                      color: themeMode == "light"
                          ? Get.currentRoute == "/EntryCompaniesDevices"
                              ? AppColors.activeColor
                              : Get.currentRoute == "/ExitCompaniesDevices"
                                  ? AppColors.red
                                  : primaryColor
                          : AppColors.white,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(),
          _buildDeviceDetailRow("Device Number".tr, LucideIcons.qrCode,
              device.deviceNumber ?? "-", textColor, subTextColor),
          const SizedBox(height: 8),
          _buildDeviceDetailRow("Device Type".tr, LucideIcons.monitorSmartphone,
              device.deviceTypeTitleAr ?? "-", textColor, subTextColor),
          const SizedBox(height: 8),
          _buildDeviceDetailRow("Device Category".tr, LucideIcons.layers,
              device.deviceCategoryTitleAr ?? "-", textColor, subTextColor),
          const SizedBox(height: 15),
          InkWell(
            onTap: () => _confirmDeleteDevice(context, controller, device),
            child: Row(
              children: [
                Icon(LucideIcons.trash2, color: Colors.red.shade400, size: 18),
                const SizedBox(width: 5),
                Text("Delete Device".tr,
                    style: TextStyle(
                        fontFamily: 'Almarai',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade400)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceDetailRow(String label, IconData icon, String value,
      Color textColor, Color subTextColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 24, color: textColor),
            const SizedBox(width: 5),
            Text(label,
                style: TextStyle(
                    fontFamily: 'Almarai', fontSize: 18, color: textColor)),
          ],
        ),
        Text(value,
            style: TextStyle(
                fontFamily: 'Almarai',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: subTextColor)),
      ],
    );
  }

  Widget _buildNoteInput(
      CompanyDevicesController controller, Color cardBg, Color subTextColor) {
    return Container(
      decoration:
          BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(16)),
      child: TextFormField(
        controller: controller.noteController,
        maxLines: 2,
        textInputAction: TextInputAction.done,
        decoration: InputDecoration(
          enabled: true,
          label:  Text("Extra Notes...".tr),
          labelStyle: TextStyle(color: subTextColor),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
                color: themeMode == "light"
                    ? Get.currentRoute == "/EntryCompaniesDevices"
                        ? AppColors.activeColor.withValues(alpha: 0.5)
                        : Get.currentRoute == "/ExitCompaniesDevices"
                            ? AppColors.red.withValues(alpha: 0.5)
                            : AppColors.buttonBlue.withValues(alpha: 0.5)
                    : AppColors.white,
                width: 1.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
                color: themeMode == "light"
                    ? Get.currentRoute == "/EntryCompaniesDevices"
                        ? AppColors.activeColor.withValues(alpha: 0.5)
                        : Get.currentRoute == "/ExitCompaniesDevices"
                            ? AppColors.red.withValues(alpha: 0.5)
                            : AppColors.buttonBlue.withValues(alpha: 0.5)
                    : AppColors.white,
                width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(
                color: themeMode == "light"
                    ? Get.currentRoute == "/EntryCompaniesDevices"
                        ? AppColors.activeColor.withValues(alpha: 0.5)
                        : Get.currentRoute == "/ExitCompaniesDevices"
                            ? AppColors.red.withValues(alpha: 0.5)
                            : AppColors.buttonBlue.withValues(alpha: 0.5)
                    : AppColors.white,
                width: 1.5),
          ),
          contentPadding:
              const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        ),
      ),
    );
  }

  void _handleSearch(BuildContext context, CompanyDevicesController controller,
      Color primaryColor) {
    if (controller.barcodeController.text.trim().isNotEmpty) {
      controller.getDataFromScanner(controller.barcodeController.text.trim());
    } else {
      Vibration.vibrate(duration: 500);
      QuickAlert.show(
        context: context,
        type: QuickAlertType.warning,
        title: "Warning".tr, ///////////////////////// fix it tommorow
        text: "Please Enter ID Number First".tr,
        confirmBtnColor: themeMode == "light" ?  Get.currentRoute == "/EntryCompaniesDevices"  ? AppColors.activeColor : Get.currentRoute == "/ExitCompaniesDevices" ? AppColors.red : AppColors.mainColor : AppColors.white,
        titleColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
        backgroundColor: themeMode == "light" ? AppColors.white : AppColors.blockedColor,
        textColor: themeMode ==  "light" ? AppColors.blockedColor : AppColors.white ,
        confirmBtnTextStyle: TextStyle(
            color: themeMode ==  "light" ? AppColors.white : AppColors.blockedColor,
            fontSize: 16
        ),
      );
    }
  }

  void _confirmDeleteDevice(BuildContext context,
      CompanyDevicesController controller, dynamic device) {
    QuickAlert.show(
      width: Get.width < 600 ? 150 : 200,
      context: context,
      type: QuickAlertType.error,
      barrierDismissible: false,
      showConfirmBtn: false,
      title: "Confirm Delete".tr,
      titleColor: themeMode == "light"
          ? AppColors.blockedColor
          : themeMode == "custom"
              ? AppColors.blockedColor
              : AppColors.white,
      backgroundColor: themeMode == "light"
          ? AppColors.white
          : themeMode == "custom"
              ? AppColors.white
              : AppColors.blockedColor,
      widget: Column(
        children: [
          const SizedBox(height: 10),
          Text(
            "${"Are you sure to delete this device".tr} ${device.deviceNumber} ?",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: themeMode == "light"
                    ? AppColors.blockedColor
                    : themeMode == "custom"
                        ? AppColors.blockedColor
                        : AppColors.white),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                      color: themeMode == "light"
                          ? Get.currentRoute == "/EntryCompaniesDevices"
                              ? AppColors.activeColor
                              : Get.currentRoute == "/ExitCompaniesDevices"
                                  ? AppColors.red
                                  : AppColors.blockedColor
                          : themeMode == "custom"
                              ? AppColors.greenColor
                              : AppColors.white,
                      width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                ),
                onPressed: () {
                  Get.back();
                },
                child: Text(
                  "Cancel".tr,
                  style: TextStyle(
                    color: themeMode == "light"
                        ? Get.currentRoute == "/EntryCompaniesDevices"
                            ? AppColors.activeColor
                            : Get.currentRoute == "/ExitCompaniesDevices"
                                ? AppColors.red
                                : AppColors.blockedColor
                        : themeMode == "custom"
                            ? AppColors.greenColor
                            : AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeMode == "light"
                      ? Get.currentRoute == "/EntryCompaniesDevices"
                          ? AppColors.activeColor
                          : Get.currentRoute == "/ExitCompaniesDevices"
                              ? AppColors.red
                              : AppColors.mainColor
                      : AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                ),
                onPressed: () {
                  controller.devicesList.remove(device);
                  if (controller.devicesList.isEmpty) {
                    controller.noteController.clear();
                  }
                  controller.update();
                  Get.back();
                },
                child: Text(
                  "Delete".tr,
                  style: TextStyle(
                    color: themeMode == "light"
                        ? AppColors.white
                        : AppColors.blockedColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showFullImage(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(0),
        child: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: Container(
                  width: Get.width,
                  constraints: BoxConstraints(
                    maxWidth: Get.width,
                    maxHeight: Get.height * 0.85,
                  ),
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DeviceActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color bgColor;
  final Color textColor;
  final bool isOutlined;
  final VoidCallback onTap;
  final bool isVertical;

  const DeviceActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.bgColor,
    required this.textColor,
    this.isOutlined = false,
    required this.onTap,
    this.isVertical = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(minHeight: isVertical ? 125 : 70),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          border: isOutlined ? Border.all(color: Colors.grey.shade200) : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: isVertical
            ? Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingAnimatedIcon(
                    child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isOutlined && themeMode == "light"
                              ? AppColors.primaryColor.withValues(alpha: 0.1)
                              : Colors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          icon,
                          color: isOutlined && themeMode == "light"
                              ? AppColors.primaryColor
                              : Colors.white,
                        )),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontFamily: 'Almarai',
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        height: 1.3),
                  ),
                ],
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingAnimatedIcon(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isOutlined
                            ? AppColors.primaryColor.withValues(alpha: 0.1)
                            : Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon,
                          color: isOutlined
                              ? AppColors.primaryColor
                              : Colors.white),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Text(
                    label,
                    style: TextStyle(
                        fontFamily: 'Almarai',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: textColor),
                  ),
                ],
              ),
      ),
    );
  }
}
