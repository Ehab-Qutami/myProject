import 'dart:convert';

ZonesModel zonesModelFromJson(String str) =>
    ZonesModel.fromJson(json.decode(str));

String zonesModelToJson(ZonesModel data) => json.encode(data.toJson());

class ZonesModel {
  bool? isSuccess;
  dynamic validations;
  List<Zone>? zones;

  ZonesModel({
    this.isSuccess,
    this.validations,
    this.zones,
  });

  factory ZonesModel.fromJson(Map<String, dynamic> json) => ZonesModel(
        isSuccess: json["IsSuccess"],
        validations: json["Validations"],
        zones: json["Result"] == null
            ? []
            : List<Zone>.from(json["Result"]!.map((x) => Zone.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "IsSuccess": isSuccess,
        "Validations": validations,
        "Result": zones == null
            ? []
            : List<dynamic>.from(zones!.map((x) => x.toJson())),
      };
}

class Zone {
  int? zonId;
  String? zoneTitle;
  String? zoneCode;
  String? siteTitle;
  bool? hasCarAccess;
  dynamic gateAccessFrom;
  dynamic gateAccessTo;
  dynamic color;
  dynamic parentId;

  Zone({
    this.zonId,
    this.zoneTitle,
    this.zoneCode,
    this.siteTitle,
    this.hasCarAccess,
    this.gateAccessFrom,
    this.gateAccessTo,
    this.color,
    this.parentId,
  });

  factory Zone.fromJson(Map<String, dynamic> json) => Zone(
        zonId: json["ZonID"],
        zoneTitle: json["ZoneTitle"],
        siteTitle: json["SiteTitle"],
        zoneCode: json["ZoneCode"],
        hasCarAccess: json["HasCarAccess"],
        gateAccessFrom: json["GateAccessFrom"],
        gateAccessTo: json["GateAccessTo"],
        color: json["Color"],
        parentId: json["ParentID"],
      );

  Map<String, dynamic> toJson() => {
        "ZonID": zonId,
        "ZoneTitle": zoneTitle,
        "SiteTitle": siteTitle,
        "ZoneCode": zoneCode,
        "HasCarAccess": hasCarAccess,
        "GateAccessFrom": gateAccessFrom,
        "GateAccessTo": gateAccessTo,
        "Color": color,
        "ParentID": parentId,
      };
}
