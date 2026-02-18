// To parse this JSON data, do
//
//     final getCompaniesDevices = getCompaniesDevicesFromJson(jsonString);

import 'dart:convert';

GetCompaniesDevices getCompaniesDevicesFromJson(String str) =>
    GetCompaniesDevices.fromJson(json.decode(str));

String getCompaniesDevicesToJson(GetCompaniesDevices data) =>
    json.encode(data.toJson());

class GetCompaniesDevices {
  bool? isSuccess;
  dynamic totalCount;
  dynamic siteId;
  dynamic validations;
  List<CompanyDevices>? result;

  GetCompaniesDevices({
    this.isSuccess,
    this.totalCount,
    this.siteId,
    this.validations,
    this.result,
  });

  factory GetCompaniesDevices.fromJson(Map<String, dynamic> json) =>
      GetCompaniesDevices(
        isSuccess: json["IsSuccess"],
        totalCount: json["TotalCount"],
        siteId: json["SiteID"],
        validations: json["Validations"],
        result: json["Result"] == null
            ? []
            : List<CompanyDevices>.from(
            json["Result"].map((x) => CompanyDevices.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "IsSuccess": isSuccess,
    "TotalCount": totalCount,
    "SiteID": siteId,
    "Validations": validations,
    "Result": result == null
        ? []
        : List<dynamic>.from(result!.map((x) => x.toJson())),
  };
}

class CompanyDevices {
  bool isSelected = true;
  int? palaceDevicesId;
  dynamic deviceTypeId;
  dynamic deviceCategoryId;
  int? projectId;
  String? deviceNumber;
  dynamic createdBy;
  dynamic createdDate;
  int? status;
  dynamic userId;
  String? deviceCategoryTitleAr;
  dynamic deviceCategoryTitleEn;
  String? deviceTypeTitleAr;
  dynamic deviceTypeTitleEn;
  String? deviceSubCategoryTitleAr;
  dynamic projectName;
  dynamic letterNumber;
  dynamic fileName;
  dynamic companyName;
  dynamic hosterDepartmentTitle;
  dynamic qrCodeImage;
  dynamic attachment;
  dynamic deviceSubCategoryTitleEn;
  bool? notExsistType;
  bool? isDeviceNumberExsist;
  bool? notExsistCategory;
  bool? notExsistSubCategory;
  int? rowIndex;
  int? lastTransactionType ;
  bool? isIncomplete;
  dynamic qrCodeValue;
  dynamic missingList;
  dynamic newList;
  dynamic allLists;

  CompanyDevices({
    bool isSelected = true,
    this.palaceDevicesId,
    this.deviceTypeId,
    this.deviceCategoryId,
    this.projectId,
    this.deviceNumber,
    this.createdBy,
    this.createdDate,
    this.status,
    this.userId,
    this.deviceCategoryTitleAr,
    this.deviceCategoryTitleEn,
    this.deviceTypeTitleAr,
    this.deviceTypeTitleEn,
    this.deviceSubCategoryTitleAr,
    this.projectName,
    this.letterNumber,
    this.fileName,
    this.companyName,
    this.hosterDepartmentTitle,
    this.qrCodeImage,
    this.attachment,
    this.deviceSubCategoryTitleEn,
    this.notExsistType,
    this.isDeviceNumberExsist,
    this.notExsistCategory,
    this.notExsistSubCategory,
    this.rowIndex,
    this.lastTransactionType,
    this.isIncomplete,
    this.qrCodeValue,
    this.missingList,
    this.newList,
    this.allLists,
  });

  factory CompanyDevices.fromJson(Map<String, dynamic> json) => CompanyDevices(
    palaceDevicesId: json["PalaceDevicesID"],
    deviceTypeId: json["DeviceTypeID"],
    deviceCategoryId: json["DeviceCategoryID"],
    projectId: json["ProjectID"],
    deviceNumber: json["DeviceNumber"],
    createdBy: json["CreatedBy"],
    createdDate: json["CreatedDate"],
    status: json["Status"],
    userId: json["UserID"],
    deviceCategoryTitleAr: json["DeviceCategoryTitleAr"],
    deviceCategoryTitleEn: json["DeviceCategoryTitleEn"],
    deviceTypeTitleAr: json["DeviceTypeTitleAr"],
    deviceTypeTitleEn: json["DeviceTypeTitleEn"],
    deviceSubCategoryTitleAr: json["DeviceSubCategoryTitleAr"],
    projectName: json["ProjectName"],
    letterNumber: json["LetterNumber"],
    fileName: json["FileName"],
    companyName: json["CompanyName"],
    hosterDepartmentTitle: json["HosterDepartmentTitle"],
    qrCodeImage: json["QrCodeImage"],
    attachment: json["Attachment"],
    deviceSubCategoryTitleEn: json["DeviceSubCategoryTitleEn"],
    notExsistType: json["NotExsistType"],
    isDeviceNumberExsist: json["IsDeviceNumberExsist"],
    notExsistCategory: json["NotExsistCategory"],
    notExsistSubCategory: json["NotExsistSubCategory"],
    rowIndex: json["RowIndex"],
    lastTransactionType: json["LastTransactionType"],
    isIncomplete: json["IsIncomplete"],
    qrCodeValue: json["QrCodeValue"],
    missingList: json["MissingList"],
    newList: json["NewList"],
    allLists: json["AllLists"],
  );

  Map<String, dynamic> toJson() => {
    "PalaceDevicesID": palaceDevicesId,
    "DeviceTypeID": deviceTypeId,
    "DeviceCategoryID": deviceCategoryId,
    "ProjectID": projectId,
    "DeviceNumber": deviceNumber,
    "CreatedBy": createdBy,
    "CreatedDate": createdDate,
    "Status": status,
    "UserID": userId,
    "DeviceCategoryTitleAr": deviceCategoryTitleAr,
    "DeviceCategoryTitleEn": deviceCategoryTitleEn,
    "DeviceTypeTitleAr": deviceTypeTitleAr,
    "DeviceTypeTitleEn": deviceTypeTitleEn,
    "DeviceSubCategoryTitleAr": deviceSubCategoryTitleAr,
    "ProjectName": projectName,
    "LetterNumber": letterNumber,
    "FileName": fileName,
    "CompanyName": companyName,
    "HosterDepartmentTitle": hosterDepartmentTitle,
    "QrCodeImage": qrCodeImage,
    "Attachment": attachment,
    "DeviceSubCategoryTitleEn": deviceSubCategoryTitleEn,
    "NotExsistType": notExsistType,
    "IsDeviceNumberExsist": isDeviceNumberExsist,
    "NotExsistCategory": notExsistCategory,
    "NotExsistSubCategory": notExsistSubCategory,
    "RowIndex": rowIndex,
    "LastTransactionType": lastTransactionType,
    "IsIncomplete": isIncomplete,
    "QrCodeValue": qrCodeValue,
    "MissingList": missingList,
    "NewList": newList,
    "AllLists": allLists,
  };
}


  EntryDevices entryDevicesFromJson(String str) => EntryDevices.fromJson(json.decode(str));

  String entryDevicesToJson(EntryDevices data) => json.encode(data.toJson());

  class EntryDevices {
    final bool ok;
    final String message;
    final String status;
    final List<int> processedIds;
    final List<int> failedIds;
    final List<int> remainingIds;

    EntryDevices({
      required this.ok,
      required this.message,
      required this.status,
      required this.processedIds,
      required this.failedIds,
      required this.remainingIds,
    });

    factory EntryDevices.fromJson(Map<String, dynamic> json) => EntryDevices(
      ok: json["ok"] ?? false,
      message: json["message"] ?? "",
      status: json["status"] ?? "error",
      processedIds: List<int>.from(json["processedIds"] ?? []),
      failedIds: List<int>.from(json["failedIds"] ?? []),
      remainingIds: List<int>.from(json["remainingIds"] ?? []),
    );

    Map<String, dynamic> toJson() => {
      "ok": ok,
      "message": message,
      "status": status,
      "action": "entry",
      "processedIds": processedIds,
      "failedIds": failedIds,
      "remainingIds": remainingIds == null ? [] : List<dynamic>.from(remainingIds!.map((x) => x)),
    };
  }
