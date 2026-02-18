import 'dart:convert';

AllActivePasses allActivePassesFromJson(String str) =>
    AllActivePasses.fromJson(json.decode(str));

String allActivePassesToJson(AllActivePasses data) =>
    json.encode(data.toJson());

class AllActivePasses {
  bool? isSuccess;
  dynamic validations;
  List<PersonPass>? result;
  int? totalCount;
  dynamic siteId;

  AllActivePasses({
    this.isSuccess,
    this.validations,
    this.result,
    this.totalCount,
    this.siteId,
  });

  factory AllActivePasses.fromJson(Map<String, dynamic> json) =>
      AllActivePasses(
        isSuccess: json["IsSuccess"],
        validations: json["Validations"],
        totalCount: json["TotalCount"],
        siteId: json["SiteID"],
        result: json["Result"] == null
            ? []
            : List<PersonPass>.from(json["Result"]!.map((x) => PersonPass.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "IsSuccess": isSuccess,
    "Validations": validations,
    "TotalCount": totalCount,
    "SiteID": siteId,
    "Result": result == null
        ? []
        : List<dynamic>.from(result!.map((x) => x.toJson())),
  };
}

class PersonPass {
  String? passType;
  String? photoUrl;
  String? fullName;
  String? passExpiryDate;
  dynamic? authorityDate;
  DateTime? passExpiryFullDate;
  String? companyName;
  String? nationalityName;
  String? nationalityFlagUrl;
  String? id;
  int? passId;
  String? palaceName;
  int? nationalityId;
  List<PersonZone>? zones;
  String? hosterTitle;
  List<Weapon>? weapons;
  Car? car;
  String? rankName;
  String? postion;
  String? comment;
  int? requesterId;
  int? statusId;
  String? statusText;
  String? pdaComment;
  String? timeStart;
  String? timeEnd;
  dynamic pdaZoneComment;
  dynamic bioTemplateData;
  dynamic numOfPrints;
  String? nationalIdPhoto;

  PersonPass({
    this.passType,
    this.photoUrl,
    this.fullName,
    this.passExpiryDate,
    this.authorityDate,
    this.passExpiryFullDate,
    this.companyName,
    this.nationalityName,
    this.nationalityFlagUrl,
    this.id,
    this.passId,
    this.palaceName,
    this.nationalityId,
    this.zones,
    this.hosterTitle,
    this.weapons,
    this.car,
    this.rankName,
    this.postion,
    this.comment,
    this.requesterId,
    this.statusId,
    this.statusText,
    this.pdaComment,
    this.timeStart,
    this.timeEnd,
    this.pdaZoneComment,
    this.bioTemplateData,
    this.nationalIdPhoto,
    this.numOfPrints,
  });

  factory PersonPass.fromJson(Map<String, dynamic> json) => PersonPass(
    passType: json["PassType"],
    photoUrl: json["PhotoUrl"],
    fullName: json["FullName"],
    passExpiryDate: json["PassExpiryDate"],
    authorityDate: json["AuthorityDate"] ,
    passExpiryFullDate: json["PassExpiryFullDate"] == null ?
    null : DateTime.parse(json["PassExpiryFullDate"]),
    companyName: json["CompanyName"],
    nationalityName: json["NationalityName"],
    nationalityFlagUrl: json["NationalityFlagUrl"],
    id: json["ID"],
    passId: json["PassID"],
    palaceName: json["PalaceName"],
    nationalityId: json["NationalityID"],
    zones: json["Zones"] == null
        ? []
        : List<PersonZone>.from(json["Zones"]!.map((x) => PersonZone.fromJson(x))),
    hosterTitle: json["HosterTitle"],
    weapons: json["Weapons"] == null ? [] : List<Weapon>.from(json["Weapons"]!.map((x) => Weapon.fromJson(x))),
    car: json["Car"] == null ? null : Car.fromJson(json["Car"]),
    rankName: json["RankName"],
    postion: json["Postion"],
    comment: json["Comment"],
    requesterId: json["RequesterID"],
    statusId: json["StatusID"],
    statusText: json["StatusText"],
    pdaComment: json["PDAComment"],
    timeStart: json["TimeStart"],
    timeEnd: json["TimeEnd"],
    pdaZoneComment: json["PDAZoneComment"],
    bioTemplateData: json["BioTemplateData"],
    nationalIdPhoto: json["NationalIDPhoto"],
    numOfPrints: json["PrintNumber"],
  );

  Map<String, dynamic> toJson() => {
    "PassType": passType,
    "PhotoUrl": photoUrl,
    "FullName": fullName,
    "PassExpiryDate": passExpiryDate,
    "AuthorityDate": authorityDate,
    "PassExpiryFullDate": passExpiryFullDate?.toIso8601String(),
    "CompanyName": companyName,
    "NationalityName": nationalityName,
    "NationalityFlagUrl": nationalityFlagUrl,
    "ID": id,
    "PassID": passId,
    "PalaceName": palaceName,
    "NationalityID": nationalityId,
    "Zones": zones == null
        ? []
        : List<dynamic>.from(zones!.map((x) => x.toJson())),
    "HosterTitle": hosterTitle,
    "Weapons": weapons == null ? [] : List<dynamic>.from(weapons!.map((x) => x.toJson())),
    "Car": car?.toJson(),
    "RankName": rankName,
    "Postion": postion,
    "Comment": comment,
    "RequesterID": requesterId,
    "StatusID": statusId,
    "StatusText": statusText,
    "PDAComment": pdaComment,
    "TimeStart": timeStart,
    "TimeEnd": timeEnd,
    "PDAZoneComment": pdaZoneComment,
    "BioTemplateData": bioTemplateData,
    "NationalIDPhoto": nationalIdPhoto,
    "PrintNumber": numOfPrints,
  };
}

class Car {
  String? carPlatteNumber;
  String? carCompany;
  String? carPassExpiryDate;
  String? carOwnerName;
  String? carManufacture;
  String? carModel;
  String? carYear;
  String? carColor;
  String? carVinNo;
  String? carLicenseExpiryDate;
  List<dynamic>? authorizedDrivers;
  dynamic zones;
  int? vehicleId;
  int? requestId;

  Car({
    this.carPlatteNumber,
    this.carCompany,
    this.carPassExpiryDate,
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
  });

  factory Car.fromJson(Map<String, dynamic> json) => Car(
    carPlatteNumber: json["CarPlatteNumber"],
    carCompany: json["CarCompany"],
    carPassExpiryDate: json["CarPassExpiryDate"],
    carOwnerName: json["CarOwnerName"],
    carManufacture: json["CarManufacture"],
    carModel: json["CarModel"],
    carYear: json["CarYear"],
    carColor: json["CarColor"],
    carVinNo: json["CarVinNo"],
    carLicenseExpiryDate: json["CarLicenseExpiryDate"],
    authorizedDrivers: json["AuthorizedDrivers"] == null
        ? []
        : List<dynamic>.from(json["AuthorizedDrivers"]!.map((x) => x)),
    zones: json["Zones"],
    vehicleId: json["VehicleID"],
    requestId: json["RequestID"],
  );

  Map<String, dynamic> toJson() => {
    "CarPlatteNumber": carPlatteNumber,
    "CarCompany": carCompany,
    "CarPassExpiryDate": carPassExpiryDate,
    "CarOwnerName": carOwnerName,
    "CarManufacture": carManufacture,
    "CarModel": carModel,
    "CarYear": carYear,
    "CarColor": carColor,
    "CarVinNo": carVinNo,
    "CarLicenseExpiryDate": carLicenseExpiryDate,
    "AuthorizedDrivers": authorizedDrivers == null
        ? []
        : List<dynamic>.from(authorizedDrivers!.map((x) => x)),
    "Zones": zones,
    "VehicleID": vehicleId,
    "RequestID": requestId,
  };
}

class PersonZone {
  int? zonId;
  String? zoneTitle;
  String? zoneCode;
  bool? hasCarAccess;
  dynamic gateAccessFrom;
  DateTime? gateAccessFromDate;
  DateTime? gateAccessToDate;
  dynamic gateAccessTo;
  String? color;
  dynamic parentId;

  PersonZone({
    this.zonId,
    this.zoneTitle,
    this.zoneCode,
    this.hasCarAccess,
    this.gateAccessFrom,
    this.gateAccessFromDate,
    this.gateAccessToDate,
    this.gateAccessTo,
    this.color,
    this.parentId,
  });

  factory PersonZone.fromJson(Map<String, dynamic> json) => PersonZone(
    zonId: json["ZonID"],
    zoneTitle: json["ZoneTitle"],
    zoneCode: json["ZoneCode"],
    hasCarAccess: json["HasCarAccess"],
    gateAccessFrom: json["GateAccessFrom"],
    gateAccessFromDate: json["GateAccessFromDate"] == null ? null : DateTime.parse(json["GateAccessFromDate"]),
    gateAccessToDate: json["GateAccessToDate"] == null ? null : DateTime.parse(json["GateAccessToDate"]),
    gateAccessTo: json["GateAccessTo"],
    color: json["Color"],
    parentId: json["ParentID"],
  );

  Map<String, dynamic> toJson() => {
    "ZonID": zonId,
    "ZoneTitle": zoneTitle,
    "ZoneCode": zoneCode,
    "HasCarAccess": hasCarAccess,
    "GateAccessFrom": gateAccessFrom,
    "GateAccessFromDate": gateAccessFromDate?.toIso8601String(),
    "GateAccessToDate": gateAccessToDate?.toIso8601String(),
    "GateAccessTo": gateAccessTo,
    "Color": color,
    "ParentID": parentId,
  };
}
class Weapon {
  String? weaponNo;
  String? weaponType;
  String? weaponDescription;

  Weapon({
    this.weaponNo,
    this.weaponType,
    this.weaponDescription,
  });

  factory Weapon.fromJson(Map<String, dynamic> json) => Weapon(
    weaponNo: json["WeaponNo"],
    weaponType: json["WeaponType"],
    weaponDescription: json["WeaponDescription"],
  );

  Map<String, dynamic> toJson() => {
    "WeaponNo": weaponNo,
    "WeaponType": weaponType,
    "WeaponDescription": weaponDescription,
  };
}