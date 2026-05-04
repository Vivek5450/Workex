class SendOtpResponseModel {
  int? code;
  String? message;

  SendOtpResponseModel({this.code, this.message});

  SendOtpResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    return data;
  }
}