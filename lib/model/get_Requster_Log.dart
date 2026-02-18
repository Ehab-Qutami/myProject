// To parse this JSON data, do
//
//     final getRequesterLog = getRequesterLogFromJson(jsonString);

import 'dart:convert';

GetRequesterLog getRequesterLogFromJson(String str) => GetRequesterLog.fromJson(json.decode(str));

String getRequesterLogToJson(GetRequesterLog data) => json.encode(data.toJson());

class GetRequesterLog {
  bool? isSuccess;
  dynamic totalCount;
  dynamic siteId;
  dynamic validations;
  List<GetReq>? result;

  GetRequesterLog({
    this.isSuccess,
    this.totalCount,
    this.siteId,
    this.validations,
    this.result,
  });

  factory GetRequesterLog.fromJson(Map<String, dynamic> json) => GetRequesterLog(
    isSuccess: json["IsSuccess"],
    totalCount: json["TotalCount"],
    siteId: json["SiteID"],
    validations: json["Validations"],
    result: json["Result"] == null ? [] : List<GetReq>.from(json["Result"]!.map((x) => GetReq.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "IsSuccess": isSuccess,
    "TotalCount": totalCount,
    "SiteID": siteId,
    "Validations": validations,
    "Result": result == null ? [] : List<dynamic>.from(result!.map((x) => x.toJson())),
  };
}

class GetReq {
  int? requesterId;
  int? entryType;
  dynamic mac;
  dynamic username;
  int? gateZoneId;
  dynamic isLoginWithCar;
  bool? isInquiry;
  dynamic nationalityId;
  DateTime? transactionDate;
  dynamic entranceStatus;
  dynamic message;
  String? fullName;
  String? nationality;
  String? idNumber;
  int? status;
  int? statusAction;
  String? nationalityFlagUrl;
  dynamic position;
  String? hosterDepartmentTitle;
  String? companyTitle;
  String? nationalPhoto;
  String? photo;
  Car? car;

  GetReq({
    this.requesterId,
    this.entryType,
    this.mac,
    this.username,
    this.gateZoneId,
    this.isLoginWithCar,
    this.isInquiry,
    this.nationalityId,
    this.transactionDate,
    this.entranceStatus,
    this.message,
    this.fullName,
    this.nationality,
    this.idNumber,
    this.status,
    this.statusAction,
    this.nationalityFlagUrl,
    this.position,
    this.hosterDepartmentTitle,
    this.companyTitle,
    this.nationalPhoto,
    this.photo,
    this.car,
  });

  factory GetReq.fromJson(Map<String, dynamic> json) => GetReq(
    requesterId: json["RequesterID"],
    entryType: json["entryType"],
    mac: json["mac"],
    username: json["username"],
    gateZoneId: json["gateZoneID"],
    isLoginWithCar: json["IsLoginWithCar"],
    isInquiry: json["isInquiry"],
    nationalityId: json["NationalityID"],
    transactionDate: json["TransactionDate"] == null ? null : DateTime.parse(json["TransactionDate"]),
    entranceStatus: json["EntranceStatus"],
    message: json["message"],
    fullName: json["FullName"],
    nationality: json["Nationality"],
    idNumber: json["IDNumber"],
    status: json["Status"],
    statusAction: json["StatusAction"],
    nationalityFlagUrl: json["NationalityFlagUrl"],
    position: json["Position"],
    hosterDepartmentTitle: json["HosterDepartmentTitle"],
    companyTitle: json["CompanyTitle"],
    nationalPhoto: json["NationalPhoto"],
    photo: json["Photo"],
    car: json["Car"] == null ? null : Car.fromJson(json["Car"]),
  );

  Map<String, dynamic> toJson() => {
    "RequesterID": requesterId,
    "entryType": entryType,
    "mac": mac,
    "username": username,
    "gateZoneID": gateZoneId,
    "IsLoginWithCar": isLoginWithCar,
    "isInquiry": isInquiry,
    "NationalityID": nationalityId,
    "TransactionDate": transactionDate?.toIso8601String(),
    "EntranceStatus": entranceStatus,
    "message": message,
    "FullName": fullName,
    "Nationality": nationality,
    "IDNumber": idNumber,
    "Status": status,
    "StatusAction": statusAction,
    "NationalityFlagUrl": nationalityFlagUrl,
    "Position": position,
    "HosterDepartmentTitle": hosterDepartmentTitle,
    "CompanyTitle": companyTitle,
    "NationalPhoto": nationalPhoto,
    "Photo": photo,
    "Car": car?.toJson(),
  };
}

class Car {
  dynamic authorityDate;
  dynamic carPlatteNumber;
  String? carCompany;
  dynamic carPassExpiryDate;
  DateTime? carPassExpiryDateFull;
  dynamic carOwnerName;
  String? carManufacture;
  String? carModel;
  dynamic carYear;
  dynamic carColor;
  String? carVinNo;
  dynamic carLicenseExpiryDate;
  List<dynamic>? authorizedDrivers;
  dynamic zones;
  int? vehicleId;
  int? requestId;
  int? totalCount;
  int? processType;

  Car({
    this.authorityDate,
    this.carPlatteNumber,
    this.carCompany,
    this.carPassExpiryDate,
    this.carPassExpiryDateFull,
    this.carOwnerName,
    this.carManufacture,
    this.carModel,
    this.carYear,
    this.carColor,
    this.carVinNo,
    this.carLicenseExpiryDate,
    this.authorizedDrivers,
    this.zones,
    this.vehicleId,
    this.requestId,
    this.totalCount,
    this.processType,
  });

  factory Car.fromJson(Map<String, dynamic> json) => Car(
    authorityDate: json["AuthorityDate"],
    carPlatteNumber: json["CarPlatteNumber"],
    carCompany: json["CarCompany"],
    carPassExpiryDate: json["CarPassExpiryDate"],
    carPassExpiryDateFull: json["CarPassExpiryDateFull"] == null ? null : DateTime.parse(json["CarPassExpiryDateFull"]),
    carOwnerName: json["CarOwnerName"],
    carManufacture: json["CarManufacture"],
    carModel: json["CarModel"],
    carYear: json["CarYear"],
    carColor: json["CarColor"],
    carVinNo: json["CarVinNo"],
    carLicenseExpiryDate: json["CarLicenseExpiryDate"],
    authorizedDrivers: json["AuthorizedDrivers"] == null ? [] : List<dynamic>.from(json["AuthorizedDrivers"]!.map((x) => x)),
    zones: json["Zones"],
    vehicleId: json["VehicleID"],
    requestId: json["RequestID"],
    totalCount: json["TotalCount"],
    processType: json["ProcessType"],
  );

  Map<String, dynamic> toJson() => {
    "AuthorityDate": authorityDate,
    "CarPlatteNumber": carPlatteNumber,
    "CarCompany": carCompany,
    "CarPassExpiryDate": carPassExpiryDate,
    "CarPassExpiryDateFull": carPassExpiryDateFull?.toIso8601String(),
    "CarOwnerName": carOwnerName,
    "CarManufacture": carManufacture,
    "CarModel": carModel,
    "CarYear": carYear,
    "CarColor": carColor,
    "CarVinNo": carVinNo,
    "CarLicenseExpiryDate": carLicenseExpiryDate,
    "AuthorizedDrivers": authorizedDrivers == null ? [] : List<dynamic>.from(authorizedDrivers!.map((x) => x)),
    "Zones": zones,
    "VehicleID": vehicleId,
    "RequestID": requestId,
    "TotalCount": totalCount,
    "ProcessType": processType,
  };
}
