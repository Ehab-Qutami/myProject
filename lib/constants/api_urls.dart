

import '../main.dart';

class ApiUrls{
  static String baseUrl = ip;
  static String api = '$baseUrl/api';

  //online APIs
  static String authLogin = '$api/VMSWepApi/login';
  static String getAllZones = '$api/VMSWepApi/GetGateZones';
  static String getCarInfo = '$api/VMSWepApi/ValidateVehiclePass';
  static String personImagePath = '$baseUrl/Profile/Requesters';
  static String flagImagePath = '$baseUrl/profile/flags-normal';
  static String idImagePath = '$baseUrl/Profile/Requesters/NationalID';
  // static String getRequesterInformation = '$api/VMSWepApi/ValidatePersonPass';
  static String insertAccessLog = '$api/VMSWepApi/InsertRequesterAccessLog';
  static String insertVehicleAccessLog = '$api/VMSWepApi/InsertVehicleAccessLog';

  //mobile tracker APIs
  static String getRequesterInformation = '$api/DeviceTransactionAPI/SearchRequesters?term=';
  static String getOperationDevices = '$api/DeviceTransactionAPI/SearchDevices?term=';
  static String getCompaniesDevices = '$api/DeviceTransactionAPI/SearchDevicesCompany?term=';
  static String operationDevices = '$api/DeviceTransactionAPI/ProcessDeviceTransaction';
  static String entryDevices = '$api/DeviceTransactionAPI/ProcessCompanyEntry';
  static String exitDevices = '$api/DeviceTransactionAPI/ProcessCompanyExit';

  //offline APIs
  static String getAllActivePasses = '$api/VMSWepApiOffLine/GetAllActiveRequests';
  static String getAllUsers = '$api/VMSWepApiOffLine/GetUserByPdaRoleID';
  static String getAllDevices = '$api/VMSWepApiOffLine/GetAllEntranceDeviceActive';
  static String getAllActiveCars = '$api/VMSWepApiOffLine/GetAllVehiclePass';
  static String syncAccessLogData = '$api/VMSWepApiOffLine/InsertRequesterAccessLogFromMobile';
  static String sendCarsLog = '$api/VMSWepApiOffLine/InsertVehicleAccessLogOffLine';
  static String getRequesterLog = '$api/VMSWepApi/GetRequesterLog';
  static String getVehiclelog = '$api/VMSWepApi/GetVehiclelog';

}