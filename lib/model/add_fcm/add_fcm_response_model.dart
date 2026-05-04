class AddFCMResponseModel {
  int? code;
  String? message;
  Data? data;

  AddFCMResponseModel({this.code, this.message, this.data});

  AddFCMResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? id;
  String? appInstanceId;
  String? token;
  String? typeOfDevice;
  String? mobileNo;

  Data(
      {this.id,
        this.appInstanceId,
        this.token,
        this.typeOfDevice,
        this.mobileNo});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    appInstanceId = json['app_instance_id'];
    token = json['token'];
    typeOfDevice = json['type_of_device'];
    mobileNo = json['mobile_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['app_instance_id'] = appInstanceId;
    data['token'] = token;
    data['type_of_device'] = typeOfDevice;
    data['mobile_no'] = mobileNo;
    return data;
  }
}