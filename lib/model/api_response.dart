import 'dart:convert';

ApiResponse apiResponseFromJson(String str) =>
    ApiResponse.fromJson(json.decode(str));

String apiResponseToJson(ApiResponse data) => json.encode(data.toJson());

class ApiResponse {
  bool? isSuccess;
  String? message;
  dynamic validations;
  dynamic result;

  ApiResponse({
    this.message,
    this.isSuccess,
    this.validations,
    this.result,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) => ApiResponse(
        message: json["Message"],
        isSuccess: json["IsSuccess"],
        validations: json["Validations"],
        result: json["Result"],
      );

  Map<String, dynamic> toJson() => {
        "Message": message,
        "IsSuccess": isSuccess,
        "Validations": validations,
        "Result": result,
      };
}
