class ApplyLeaveResponseModel {
  int? code;
  String? message;
  String? errorType;

  ApplyLeaveResponseModel({this.code, this.message, this.errorType});

  ApplyLeaveResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    errorType = json['error_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    data['error_type'] = errorType;
    return data;
  }
}