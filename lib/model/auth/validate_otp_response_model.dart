

import 'package:workex_jobs_flutter/model/auth/validate_otp_response_data_model.dart';

class ValidateOtpResponseModel {
  int? code;
  String? message;
  Data? data;


  ValidateOtpResponseModel({this.code, this.message, this.data});

  ValidateOtpResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['error_message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['error_message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}
