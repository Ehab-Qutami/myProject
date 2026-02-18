import 'dart:convert';

LoginModel loginModelFromJson(String str) =>
    LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  bool? isSuccess;
  List<Validation>? validations;
  Result? result;

  LoginModel({
    this.isSuccess,
    this.validations,
    this.result,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        isSuccess: json["IsSuccess"],
        validations: json["Validations"] == null ? [] : List<Validation>.
        from(json["Validations"]!.map((x) => Validation.fromJson(x))),
        result: json["Result"] == null ? null : Result.fromJson(json["Result"]),
      );

  Map<String, dynamic> toJson() => {
        "IsSuccess": isSuccess,
        "Validations": validations == null ? [] : List<dynamic>.
        from(validations!.map((x) => x.toJson())),
        "Result": result?.toJson(),
      };
}

class Result {
  bool? isAdmin;
  String? token;
  String? username;
  bool? isPdaidPhoto;

  Result({
    this.isAdmin,
    this.token,
    this.username,
    this.isPdaidPhoto,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        isAdmin: json["IsAdmin"],
        token: json["token"],
        username: json["username"],
        isPdaidPhoto: json["IsPDAIDPhoto"],
      );

  Map<String, dynamic> toJson() => {
        "IsAdmin": isAdmin,
        "token": token,
        "username": username,
        "IsPDAIDPhoto": isPdaidPhoto,
      };
}
class Validation {
  String? code;
  String? message;

  Validation({
    this.code,
    this.message,
  });

  factory Validation.fromJson(Map<String, dynamic> json) => Validation(
    code: json["Code"],
    message: json["Message"],
  );

  Map<String, dynamic> toJson() => {
    "Code": code,
    "Message": message,
  };
}