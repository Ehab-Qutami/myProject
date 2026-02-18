// To parse this JSON data, do
//
//     final personInfoModel = personInfoModelFromJson(jsonString);

import 'dart:convert';

PersonInfoModel personInfoModelFromJson(String str) => PersonInfoModel.fromJson(json.decode(str));

String personInfoModelToJson(PersonInfoModel data) => json.encode(data.toJson());

class PersonInfoModel {
  bool? isSuccess;
  dynamic totalCount;
  dynamic siteId;
  dynamic statusID;
  dynamic validations;
  List<Person>? result;

  PersonInfoModel({
    this.isSuccess,
    this.totalCount,
    this.siteId,
    this.statusID,
    this.validations,
    this.result,
  });

  factory PersonInfoModel.fromJson(Map<String, dynamic> json) => PersonInfoModel(
    isSuccess: json["IsSuccess"],
    totalCount: json["TotalCount"],
    siteId: json["SiteID"],
    statusID: json["StatusID"],
    validations: json["Validations"],
    result: json["Result"] == null ? [] : List<Person>.from(json["Result"]!.map((x) => Person.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "IsSuccess": isSuccess,
    "TotalCount": totalCount,
    "SiteID": siteId,
    "StatusID": statusID,
    "Validations": validations,
    "Result": result == null ? [] : List<dynamic>.from(result!.map((x) => x.toJson())),
  };
}

class Person {
  dynamic createdByUserName;
  bool? isAnyRequestsInProgress;
  dynamic fromDateGreen;
  dynamic toDateGreen;
  dynamic fromDateWhite;
  dynamic toDateWhite;
  dynamic attachmentContent;
  dynamic lastAccess;
  dynamic sitesIDs;
  int? type;
  bool? hasOldEntryRecord;
  dynamic parCode;
  int? requesterType;
  int? recordType;
  int? scanType;
  dynamic modifyDate;
  dynamic modifyBy;
  dynamic modi;
  int? scanNoteId;
  dynamic note;
  dynamic directiveNote;
  dynamic noteTypeTitle;
  dynamic noteTypeId;
  dynamic requestTypeTitle;
  dynamic titleGroupMessages;
  String? idTypeTitle;
  bool? isCountable;
  bool? isVip;
  bool? isPassCompany;
  int? requesterId;
  dynamic waitingNote;
  dynamic directedScanNote;
  dynamic requesterInProgressId;
  int? siteId;
  int? requesterActionStatus;
  dynamic extraAttachRow;
  dynamic bulkFileAttachment;
  String? statusName;
  dynamic userId;
  int? requesterStatusId;
  int? requestId;
  dynamic requestCode;
  int? isCapture;
  dynamic idTypeId;
  int? statusId;
  dynamic newIdNumber;
  int? idType;
  int? newIdType;
  dynamic newIdTypeTitle;
  dynamic nationalityId;
  dynamic visitPurposeTypeId;
  dynamic visitTypeId;
  int? hosterId;
  dynamic pdaComment;
  dynamic letterAttachment;
  dynamic letterAttachmentEdit;
  dynamic editLetterNumber;
  String? firstName;
  String? fullName;
  String? secondName;
  String? thirdName;
  String? lastName;
  dynamic companyName;
  String? companyNameTrim;
  dynamic companyId;
  dynamic weaponName;
  dynamic nationalIdPhoto;
  dynamic visaPhoto;
  dynamic weaponNumber;
  dynamic weaponQuantity;
  dynamic weaponDescription;
  dynamic carClassId;
  dynamic vehicleClassificationId;
  dynamic carColor;
  dynamic carYear;
  dynamic carNumber;
  bool? isHaveCar;
  bool? isWaitingForGuidance;
  dynamic companyPhone;
  String? position;
  String? idNumber;
  dynamic idExpire;
  dynamic idExpireDate;
  dynamic passExpirty;
  dynamic passExpirtyDate;
  dynamic carExpirty;
  DateTime? carExpirtyDate;
  dynamic phone;
  dynamic mobile;
  dynamic email;
  dynamic photo;
  dynamic fromDate;
  dynamic toDate;
  dynamic from;
  dynamic to;
  String? zones;
  dynamic zonesList;
  dynamic createdBy;
  DateTime? creationDate;
  int? printNumber;
  bool? isNotValidId;
  dynamic lastPrintDate;
  dynamic lastPrintBy;
  int? totalPrintNumber;
  dynamic cardNumber;
  dynamic passRequestEndType;
  dynamic passRequestEndReason;
  dynamic zonesLetterAttachment;
  dynamic passRequestBlockReson;
  dynamic rejectReason;
  dynamic noteCount;
  int? passId;
  dynamic religionId;
  dynamic hosterDepartmentId;
  dynamic rankId;
  dynamic rankName;
  dynamic hosterDeparmentTilte;
  dynamic siteTitle;
  dynamic passtypeName;
  dynamic passtypeNameEn;
  String? functionalNumber;
  dynamic representativeName;
  dynamic representativeNumber;
  int? cardTypeId;
  dynamic passStart;
  dynamic passStartDate;
  dynamic carOwner;
  bool? isDelivered;
  bool? isSecurityScan;
  bool? isDontGoToScan;
  bool? isExportSecurityScan;
  dynamic lastNote;
  int? weaponId;
  dynamic comment;
  dynamic statusTitle;
  dynamic archiveNumber;
  int? requestTypeId;
  dynamic templateId;
  dynamic timeStart;
  dynamic timeStartString;
  dynamic timeEnd;
  dynamic timeEndString;
  dynamic templateActionName;
  dynamic flag;
  dynamic zoneLists;
  dynamic attachment;
  dynamic attachments;
  dynamic scans;
  dynamic weapons;
  dynamic attachedPhoto;
  dynamic attachedNationalIdPhoto;
  dynamic attachedVisaPhoto;
  Localization? localization;
  WorkFlow? workFlow;
  dynamic cities;
  List<dynamic>? groupMessages;
  dynamic site;
  List<dynamic>? activeRequests;
  List<dynamic>? expiredRequests;
  List<dynamic>? blockedRequests;
  List<dynamic>? workFlowRequests;
  List<dynamic>? rejectedRequests;
  dynamic zonesSquares;
  dynamic timeZones;
  String? nationalityName;
  dynamic expireDate;
  dynamic lastScanDate;
  dynamic fullNameForeigner;
  dynamic passport;
  dynamic exportNumber;
  dynamic letterNumber;
  dynamic hiring;
  dynamic dateMedicalExamination;
  dynamic endDateMedicalExamination;
  dynamic transDate;
  dynamic stepName;
  dynamic delegateName;
  dynamic delegatePhone;
  dynamic delegateCreationDate;
  dynamic lastRequestId;
  bool? isSubContract;
  String? expiredDate;
  String? authorityDate;
  int? index;
  dynamic carType;
  dynamic platteNumber;
  dynamic carTypeAr;
  dynamic carTypeEn;
  dynamic periodDate;
  int? vehicleId;
  dynamic reminder;
  bool? isReminder;

  Person({
    this.createdByUserName,
    this.isAnyRequestsInProgress,
    this.fromDateGreen,
    this.toDateGreen,
    this.fromDateWhite,
    this.toDateWhite,
    this.attachmentContent,
    this.lastAccess,
    this.sitesIDs,
    this.type,
    this.hasOldEntryRecord,
    this.parCode,
    this.requesterType,
    this.recordType,
    this.scanType,
    this.modifyDate,
    this.modifyBy,
    this.modi,
    this.scanNoteId,
    this.note,
    this.directiveNote,
    this.noteTypeTitle,
    this.noteTypeId,
    this.requestTypeTitle,
    this.titleGroupMessages,
    this.idTypeTitle,
    this.isCountable,
    this.isVip,
    this.isPassCompany,
    this.requesterId,
    this.waitingNote,
    this.directedScanNote,
    this.requesterInProgressId,
    this.siteId,
    this.requesterActionStatus,
    this.extraAttachRow,
    this.bulkFileAttachment,
    this.statusName,
    this.userId,
    this.requesterStatusId,
    this.requestId,
    this.requestCode,
    this.isCapture,
    this.idTypeId,
    this.statusId,
    this.newIdNumber,
    this.idType,
    this.newIdType,
    this.newIdTypeTitle,
    this.nationalityId,
    this.visitPurposeTypeId,
    this.visitTypeId,
    this.hosterId,
    this.pdaComment,
    this.letterAttachment,
    this.letterAttachmentEdit,
    this.editLetterNumber,
    this.firstName,
    this.fullName,
    this.secondName,
    this.thirdName,
    this.lastName,
    this.companyName,
    this.companyNameTrim,
    this.companyId,
    this.weaponName,
    this.nationalIdPhoto,
    this.visaPhoto,
    this.weaponNumber,
    this.weaponQuantity,
    this.weaponDescription,
    this.carClassId,
    this.vehicleClassificationId,
    this.carColor,
    this.carYear,
    this.carNumber,
    this.isHaveCar,
    this.isWaitingForGuidance,
    this.companyPhone,
    this.position,
    this.idNumber,
    this.idExpire,
    this.idExpireDate,
    this.passExpirty,
    this.passExpirtyDate,
    this.carExpirty,
    this.carExpirtyDate,
    this.phone,
    this.mobile,
    this.email,
    this.photo,
    this.fromDate,
    this.toDate,
    this.from,
    this.to,
    this.zones,
    this.zonesList,
    this.createdBy,
    this.creationDate,
    this.printNumber,
    this.isNotValidId,
    this.lastPrintDate,
    this.lastPrintBy,
    this.totalPrintNumber,
    this.cardNumber,
    this.passRequestEndType,
    this.passRequestEndReason,
    this.zonesLetterAttachment,
    this.passRequestBlockReson,
    this.rejectReason,
    this.noteCount,
    this.passId,
    this.religionId,
    this.hosterDepartmentId,
    this.rankId,
    this.rankName,
    this.hosterDeparmentTilte,
    this.siteTitle,
    this.passtypeName,
    this.passtypeNameEn,
    this.functionalNumber,
    this.representativeName,
    this.representativeNumber,
    this.cardTypeId,
    this.passStart,
    this.passStartDate,
    this.carOwner,
    this.isDelivered,
    this.isSecurityScan,
    this.isDontGoToScan,
    this.isExportSecurityScan,
    this.lastNote,
    this.weaponId,
    this.comment,
    this.statusTitle,
    this.archiveNumber,
    this.requestTypeId,
    this.templateId,
    this.timeStart,
    this.timeStartString,
    this.timeEnd,
    this.timeEndString,
    this.templateActionName,
    this.flag,
    this.zoneLists,
    this.attachment,
    this.attachments,
    this.scans,
    this.weapons,
    this.attachedPhoto,
    this.attachedNationalIdPhoto,
    this.attachedVisaPhoto,
    this.localization,
    this.workFlow,
    this.cities,
    this.groupMessages,
    this.site,
    this.activeRequests,
    this.expiredRequests,
    this.blockedRequests,
    this.workFlowRequests,
    this.rejectedRequests,
    this.zonesSquares,
    this.timeZones,
    this.nationalityName,
    this.expireDate,
    this.lastScanDate,
    this.fullNameForeigner,
    this.passport,
    this.exportNumber,
    this.letterNumber,
    this.hiring,
    this.dateMedicalExamination,
    this.endDateMedicalExamination,
    this.transDate,
    this.stepName,
    this.delegateName,
    this.delegatePhone,
    this.delegateCreationDate,
    this.lastRequestId,
    this.isSubContract,
    this.expiredDate,
    this.authorityDate,
    this.index,
    this.carType,
    this.platteNumber,
    this.carTypeAr,
    this.carTypeEn,
    this.periodDate,
    this.vehicleId,
    this.reminder,
    this.isReminder,
  });

  factory Person.fromJson(Map<String, dynamic> json) => Person(
    createdByUserName: json["CreatedByUserName"],
    isAnyRequestsInProgress: json["IsAnyRequestsInProgress"],
    fromDateGreen: json["FromDateGreen"],
    toDateGreen: json["ToDateGreen"],
    fromDateWhite: json["FromDateWhite"],
    toDateWhite: json["ToDateWhite"],
    attachmentContent: json["AttachmentContent"],
    lastAccess: json["LastAccess"],
    sitesIDs: json["SitesIDs"],
    type: json["Type"],
    hasOldEntryRecord: json["hasOldEntryRecord"],
    parCode: json["ParCode"],
    requesterType: json["RequesterType"],
    recordType: json["RecordType"],
    scanType: json["scanType"],
    modifyDate: json["ModifyDate"],
    modifyBy: json["ModifyBy"],
    modi: json["Modi"],
    scanNoteId: json["ScanNoteID"],
    note: json["Note"],
    directiveNote: json["DirectiveNote"],
    noteTypeTitle: json["NoteTypeTitle"],
    noteTypeId: json["NoteTypeID"],
    requestTypeTitle: json["RequestTypeTitle"],
    titleGroupMessages: json["TitleGroupMessages"],
    idTypeTitle: json["IDTypeTitle"],
    isCountable: json["IsCountable"],
    isVip: json["IsVIP"],
    isPassCompany: json["IsPassCompany"],
    requesterId: json["RequesterID"],
    waitingNote: json["WaitingNote"],
    directedScanNote: json["DirectedScanNote"],
    requesterInProgressId: json["RequesterInProgressID"],
    siteId: json["SiteID"],
    requesterActionStatus: json["RequesterActionStatus"],
    extraAttachRow: json["ExtraAttachRow"],
    bulkFileAttachment: json["BulkFileAttachment"],
    statusName: json["StatusName"],
    userId: json["UserID"],
    requesterStatusId: json["RequesterStatusID"],
    requestId: json["RequestID"],
    requestCode: json["RequestCode"],
    isCapture: json["isCapture"],
    idTypeId: json["IDTypeID"],
    statusId: json["StatusID"],
    newIdNumber: json["NewIDNumber"],
    idType: json["IDType"],
    newIdType: json["NewIDType"],
    newIdTypeTitle: json["NewIDTypeTitle"],
    nationalityId: json["NationalityID"],
    visitPurposeTypeId: json["VisitPurposeTypeID"],
    visitTypeId: json["VisitTypeID"],
    hosterId: json["HosterID"],
    pdaComment: json["PDAComment"],
    letterAttachment: json["LetterAttachment"],
    letterAttachmentEdit: json["LetterAttachmentEdit"],
    editLetterNumber: json["EditLetterNumber"],
    firstName: json["FirstName"],
    fullName: json["FullName"],
    secondName: json["SecondName"],
    thirdName: json["ThirdName"],
    lastName: json["LastName"],
    companyName: json["CompanyName"],
    companyNameTrim: json["CompanyNameTrim"],
    companyId: json["CompanyID"],
    weaponName: json["WeaponName"],
    nationalIdPhoto: json["NationalIDPhoto"],
    visaPhoto: json["VisaPhoto"],
    weaponNumber: json["WeaponNumber"],
    weaponQuantity: json["WeaponQuantity"],
    weaponDescription: json["WeaponDescription"],
    carClassId: json["CarClassID"],
    vehicleClassificationId: json["VehicleClassificationID"],
    carColor: json["CarColor"],
    carYear: json["CarYear"],
    carNumber: json["CarNumber"],
    isHaveCar: json["IsHaveCar"],
    isWaitingForGuidance: json["IsWaitingForGuidance"],
    companyPhone: json["CompanyPhone"],
    position: json["Position"],
    idNumber: json["IDNumber"],
    idExpire: json["IDExpire"],
    idExpireDate: json["IDExpireDate"],
    passExpirty: json["PassExpirty"],
    passExpirtyDate: json["PassExpirtyDate"],
    carExpirty: json["CarExpirty"],
    carExpirtyDate: json["CarExpirtyDate"] == null ? null : DateTime.parse(json["CarExpirtyDate"]),
    phone: json["Phone"],
    mobile: json["Mobile"],
    email: json["Email"],
    photo: json["Photo"],
    fromDate: json["fromDate"],
    toDate: json["toDate"],
    from: json["from"],
    to: json["to"],
    zones: json["Zones"],
    zonesList: json["ZonesList"],
    createdBy: json["CreatedBy"],
    creationDate: json["CreationDate"] == null ? null : DateTime.parse(json["CreationDate"]),
    printNumber: json["PrintNumber"],
    isNotValidId: json["IsNotValidID"],
    lastPrintDate: json["LastPrintDate"],
    lastPrintBy: json["LastPrintBy"],
    totalPrintNumber: json["TotalPrintNumber"],
    cardNumber: json["CardNumber"],
    passRequestEndType: json["PassRequestEndType"],
    passRequestEndReason: json["PassRequestEndReason"],
    zonesLetterAttachment: json["ZonesLetterAttachment"],
    passRequestBlockReson: json["PassRequestBlockReson"],
    rejectReason: json["RejectReason"],
    noteCount: json["NoteCount"],
    passId: json["PassID"],
    religionId: json["ReligionID"],
    hosterDepartmentId: json["HosterDepartmentID"],
    rankId: json["RankID"],
    rankName: json["RankName"],
    hosterDeparmentTilte: json["HosterDeparmentTilte"],
    siteTitle: json["SiteTitle"],
    passtypeName: json["PasstypeName"],
    passtypeNameEn: json["PasstypeNameEn"],
    functionalNumber: json["FunctionalNumber"],
    representativeName: json["RepresentativeName"],
    representativeNumber: json["RepresentativeNumber"],
    cardTypeId: json["CardTypeID"],
    passStart: json["PassStart"],
    passStartDate: json["PassStartDate"],
    carOwner: json["CarOwner"],
    isDelivered: json["IsDelivered"],
    isSecurityScan: json["IsSecurityScan"],
    isDontGoToScan: json["IsDontGoToScan"],
    isExportSecurityScan: json["IsExportSecurityScan"],
    lastNote: json["LastNote"],
    weaponId: json["WeaponID"],
    comment: json["Comment"],
    statusTitle: json["StatusTitle"],
    archiveNumber: json["ArchiveNumber"],
    requestTypeId: json["RequestTypeID"],
    templateId: json["TemplateID"],
    timeStart: json["TimeStart"],
    timeStartString: json["TimeStartString"],
    timeEnd: json["TimeEnd"],
    timeEndString: json["TimeEndString"],
    templateActionName: json["TemplateActionName"],
    flag: json["Flag"],
    zoneLists: json["ZoneLists"],
    attachment: json["Attachment"],
    attachments: json["Attachments"],
    scans: json["Scans"],
    weapons: json["Weapons"],
    attachedPhoto: json["AttachedPhoto"],
    attachedNationalIdPhoto: json["AttachedNationalIDPhoto"],
    attachedVisaPhoto: json["AttachedVisaPhoto"],
    localization: json["Localization"] == null ? null : Localization.fromJson(json["Localization"]),
    workFlow: json["WorkFlow"] == null ? null : WorkFlow.fromJson(json["WorkFlow"]),
    cities: json["Cities"],
    groupMessages: json["GroupMessages"] == null ? [] : List<dynamic>.from(json["GroupMessages"]!.map((x) => x)),
    site: json["Site"],
    activeRequests: json["ActiveRequests"] == null ? [] : List<dynamic>.from(json["ActiveRequests"]!.map((x) => x)),
    expiredRequests: json["ExpiredRequests"] == null ? [] : List<dynamic>.from(json["ExpiredRequests"]!.map((x) => x)),
    blockedRequests: json["BlockedRequests"] == null ? [] : List<dynamic>.from(json["BlockedRequests"]!.map((x) => x)),
    workFlowRequests: json["WorkFlowRequests"] == null ? [] : List<dynamic>.from(json["WorkFlowRequests"]!.map((x) => x)),
    rejectedRequests: json["RejectedRequests"] == null ? [] : List<dynamic>.from(json["RejectedRequests"]!.map((x) => x)),
    zonesSquares: json["ZonesSquares"],
    timeZones: json["TimeZones"],
    nationalityName: json["NationalityName"],
    expireDate: json["ExpireDate"],
    lastScanDate: json["LastScanDate"],
    fullNameForeigner: json["FullNameForeigner"],
    passport: json["Passport"],
    exportNumber: json["ExportNumber"],
    letterNumber: json["LetterNumber"],
    hiring: json["Hiring"],
    dateMedicalExamination: json["DateMedicalExamination"],
    endDateMedicalExamination: json["EndDateMedicalExamination"],
    transDate: json["TransDate"],
    stepName: json["StepName"],
    delegateName: json["DelegateName"],
    delegatePhone: json["DelegatePhone"],
    delegateCreationDate: json["DelegateCreationDate"],
    lastRequestId: json["LastRequestID"],
    isSubContract: json["IsSubContract"],
    expiredDate: json["ExpiredDate"],
    authorityDate: json["AuthorityDate"],
    index: json["Index"],
    carType: json["CarType"],
    platteNumber: json["PlatteNumber"],
    carTypeAr: json["CarTypeAr"],
    carTypeEn: json["CarTypeEn"],
    periodDate: json["PeriodDate"],
    vehicleId: json["VehicleId"],
    reminder: json["Reminder"],
    isReminder: json["IsReminder"],
  );

  Map<String, dynamic> toJson() => {
    "CreatedByUserName": createdByUserName,
    "IsAnyRequestsInProgress": isAnyRequestsInProgress,
    "FromDateGreen": fromDateGreen,
    "ToDateGreen": toDateGreen,
    "FromDateWhite": fromDateWhite,
    "ToDateWhite": toDateWhite,
    "AttachmentContent": attachmentContent,
    "LastAccess": lastAccess,
    "SitesIDs": sitesIDs,
    "Type": type,
    "hasOldEntryRecord": hasOldEntryRecord,
    "ParCode": parCode,
    "RequesterType": requesterType,
    "RecordType": recordType,
    "scanType": scanType,
    "ModifyDate": modifyDate,
    "ModifyBy": modifyBy,
    "Modi": modi,
    "ScanNoteID": scanNoteId,
    "Note": note,
    "DirectiveNote": directiveNote,
    "NoteTypeTitle": noteTypeTitle,
    "NoteTypeID": noteTypeId,
    "RequestTypeTitle": requestTypeTitle,
    "TitleGroupMessages": titleGroupMessages,
    "IDTypeTitle": idTypeTitle,
    "IsCountable": isCountable,
    "IsVIP": isVip,
    "IsPassCompany": isPassCompany,
    "RequesterID": requesterId,
    "WaitingNote": waitingNote,
    "DirectedScanNote": directedScanNote,
    "RequesterInProgressID": requesterInProgressId,
    "SiteID": siteId,
    "RequesterActionStatus": requesterActionStatus,
    "ExtraAttachRow": extraAttachRow,
    "BulkFileAttachment": bulkFileAttachment,
    "StatusName": statusName,
    "UserID": userId,
    "RequesterStatusID": requesterStatusId,
    "RequestID": requestId,
    "RequestCode": requestCode,
    "isCapture": isCapture,
    "IDTypeID": idTypeId,
    "StatusID": statusId,
    "NewIDNumber": newIdNumber,
    "IDType": idType,
    "NewIDType": newIdType,
    "NewIDTypeTitle": newIdTypeTitle,
    "NationalityID": nationalityId,
    "VisitPurposeTypeID": visitPurposeTypeId,
    "VisitTypeID": visitTypeId,
    "HosterID": hosterId,
    "PDAComment": pdaComment,
    "LetterAttachment": letterAttachment,
    "LetterAttachmentEdit": letterAttachmentEdit,
    "EditLetterNumber": editLetterNumber,
    "FirstName": firstName,
    "FullName": fullName,
    "SecondName": secondName,
    "ThirdName": thirdName,
    "LastName": lastName,
    "CompanyName": companyName,
    "CompanyNameTrim": companyNameTrim,
    "CompanyID": companyId,
    "WeaponName": weaponName,
    "NationalIDPhoto": nationalIdPhoto,
    "VisaPhoto": visaPhoto,
    "WeaponNumber": weaponNumber,
    "WeaponQuantity": weaponQuantity,
    "WeaponDescription": weaponDescription,
    "CarClassID": carClassId,
    "VehicleClassificationID": vehicleClassificationId,
    "CarColor": carColor,
    "CarYear": carYear,
    "CarNumber": carNumber,
    "IsHaveCar": isHaveCar,
    "IsWaitingForGuidance": isWaitingForGuidance,
    "CompanyPhone": companyPhone,
    "Position": position,
    "IDNumber": idNumber,
    "IDExpire": idExpire,
    "IDExpireDate": idExpireDate,
    "PassExpirty": passExpirty,
    "PassExpirtyDate": passExpirtyDate,
    "CarExpirty": carExpirty,
    "CarExpirtyDate": carExpirtyDate?.toIso8601String(),
    "Phone": phone,
    "Mobile": mobile,
    "Email": email,
    "Photo": photo,
    "fromDate": fromDate,
    "toDate": toDate,
    "from": from,
    "to": to,
    "Zones": zones,
    "ZonesList": zonesList,
    "CreatedBy": createdBy,
    "CreationDate": creationDate?.toIso8601String(),
    "PrintNumber": printNumber,
    "IsNotValidID": isNotValidId,
    "LastPrintDate": lastPrintDate,
    "LastPrintBy": lastPrintBy,
    "TotalPrintNumber": totalPrintNumber,
    "CardNumber": cardNumber,
    "PassRequestEndType": passRequestEndType,
    "PassRequestEndReason": passRequestEndReason,
    "ZonesLetterAttachment": zonesLetterAttachment,
    "PassRequestBlockReson": passRequestBlockReson,
    "RejectReason": rejectReason,
    "NoteCount": noteCount,
    "PassID": passId,
    "ReligionID": religionId,
    "HosterDepartmentID": hosterDepartmentId,
    "RankID": rankId,
    "RankName": rankName,
    "HosterDeparmentTilte": hosterDeparmentTilte,
    "SiteTitle": siteTitle,
    "PasstypeName": passtypeName,
    "PasstypeNameEn": passtypeNameEn,
    "FunctionalNumber": functionalNumber,
    "RepresentativeName": representativeName,
    "RepresentativeNumber": representativeNumber,
    "CardTypeID": cardTypeId,
    "PassStart": passStart,
    "PassStartDate": passStartDate,
    "CarOwner": carOwner,
    "IsDelivered": isDelivered,
    "IsSecurityScan": isSecurityScan,
    "IsDontGoToScan": isDontGoToScan,
    "IsExportSecurityScan": isExportSecurityScan,
    "LastNote": lastNote,
    "WeaponID": weaponId,
    "Comment": comment,
    "StatusTitle": statusTitle,
    "ArchiveNumber": archiveNumber,
    "RequestTypeID": requestTypeId,
    "TemplateID": templateId,
    "TimeStart": timeStart,
    "TimeStartString": timeStartString,
    "TimeEnd": timeEnd,
    "TimeEndString": timeEndString,
    "TemplateActionName": templateActionName,
    "Flag": flag,
    "ZoneLists": zoneLists,
    "Attachment": attachment,
    "Attachments": attachments,
    "Scans": scans,
    "Weapons": weapons,
    "AttachedPhoto": attachedPhoto,
    "AttachedNationalIDPhoto": attachedNationalIdPhoto,
    "AttachedVisaPhoto": attachedVisaPhoto,
    "Localization": localization?.toJson(),
    "WorkFlow": workFlow?.toJson(),
    "Cities": cities,
    "GroupMessages": groupMessages == null ? [] : List<dynamic>.from(groupMessages!.map((x) => x)),
    "Site": site,
    "ActiveRequests": activeRequests == null ? [] : List<dynamic>.from(activeRequests!.map((x) => x)),
    "ExpiredRequests": expiredRequests == null ? [] : List<dynamic>.from(expiredRequests!.map((x) => x)),
    "BlockedRequests": blockedRequests == null ? [] : List<dynamic>.from(blockedRequests!.map((x) => x)),
    "WorkFlowRequests": workFlowRequests == null ? [] : List<dynamic>.from(workFlowRequests!.map((x) => x)),
    "RejectedRequests": rejectedRequests == null ? [] : List<dynamic>.from(rejectedRequests!.map((x) => x)),
    "ZonesSquares": zonesSquares,
    "TimeZones": timeZones,
    "NationalityName": nationalityName,
    "ExpireDate": expireDate,
    "LastScanDate": lastScanDate,
    "FullNameForeigner": fullNameForeigner,
    "Passport": passport,
    "ExportNumber": exportNumber,
    "LetterNumber": letterNumber,
    "Hiring": hiring,
    "DateMedicalExamination": dateMedicalExamination,
    "EndDateMedicalExamination": endDateMedicalExamination,
    "TransDate": transDate,
    "StepName": stepName,
    "DelegateName": delegateName,
    "DelegatePhone": delegatePhone,
    "DelegateCreationDate": delegateCreationDate,
    "LastRequestID": lastRequestId,
    "IsSubContract": isSubContract,
    "ExpiredDate": expiredDate,
    "AuthorityDate": authorityDate,
    "Index": index,
    "CarType": carType,
    "PlatteNumber": platteNumber,
    "CarTypeAr": carTypeAr,
    "CarTypeEn": carTypeEn,
    "PeriodDate": periodDate,
    "VehicleId": vehicleId,
    "Reminder": reminder,
    "IsReminder": isReminder,
  };
}

class Localization {
  dynamic hosterName;
  dynamic nationalityNameAr;
  dynamic nationalityNameEn;
  dynamic reasoneVisitPurposeAr;
  dynamic reasoneVisitPurposeEn;
  dynamic requestTypeEn;
  dynamic requestTypeAr;
  dynamic idTypeAr;
  dynamic idTypeEn;
  dynamic statusAr;
  dynamic statusEn;

  Localization({
    this.hosterName,
    this.nationalityNameAr,
    this.nationalityNameEn,
    this.reasoneVisitPurposeAr,
    this.reasoneVisitPurposeEn,
    this.requestTypeEn,
    this.requestTypeAr,
    this.idTypeAr,
    this.idTypeEn,
    this.statusAr,
    this.statusEn,
  });

  factory Localization.fromJson(Map<String, dynamic> json) => Localization(
    hosterName: json["HosterName"],
    nationalityNameAr: json["NationalityNameAr"],
    nationalityNameEn: json["NationalityNameEn"],
    reasoneVisitPurposeAr: json["ReasoneVisitPurposeAr"],
    reasoneVisitPurposeEn: json["ReasoneVisitPurposeEn"],
    requestTypeEn: json["RequestTypeEn"],
    requestTypeAr: json["RequestTypeAr"],
    idTypeAr: json["IDTypeAr"],
    idTypeEn: json["IDTypeEn"],
    statusAr: json["StatusAr"],
    statusEn: json["StatusEn"],
  );

  Map<String, dynamic> toJson() => {
    "HosterName": hosterName,
    "NationalityNameAr": nationalityNameAr,
    "NationalityNameEn": nationalityNameEn,
    "ReasoneVisitPurposeAr": reasoneVisitPurposeAr,
    "ReasoneVisitPurposeEn": reasoneVisitPurposeEn,
    "RequestTypeEn": requestTypeEn,
    "RequestTypeAr": requestTypeAr,
    "IDTypeAr": idTypeAr,
    "IDTypeEn": idTypeEn,
    "StatusAr": statusAr,
    "StatusEn": statusEn,
  };
}

class WorkFlow {
  int? workFlowId;
  int? currentStep;
  int? order;
  dynamic logs;

  WorkFlow({
    this.workFlowId,
    this.currentStep,
    this.order,
    this.logs,
  });

  factory WorkFlow.fromJson(Map<String, dynamic> json) => WorkFlow(
    workFlowId: json["workFlowID"],
    currentStep: json["CurrentStep"],
    order: json["Order"],
    logs: json["Logs"],
  );

  Map<String, dynamic> toJson() => {
    "workFlowID": workFlowId,
    "CurrentStep": currentStep,
    "Order": order,
    "Logs": logs,
  };
}
