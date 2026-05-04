class SinglePhotoUploadResponseModel {
  int? code;
  String? message;
  Data? data;

  SinglePhotoUploadResponseModel({this.code, this.message, this.data});

  SinglePhotoUploadResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = this.code;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? url;
  String? s64;
  String? s128;
  String? s256;

  Data({this.url, this.s64, this.s128, this.s256});

  Data.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    s64 = json['_64'];
    s128 = json['_128'];
    s256 = json['_256'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url'] = this.url;
    data['_64'] = this.s64;
    data['_128'] = this.s128;
    data['_256'] = this.s256;
    return data;
  }
}