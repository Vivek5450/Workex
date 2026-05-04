import 'package:workex_jobs_flutter/model/profile/document_locker/document_locker_data_model.dart';

class ProfileDocumentLockerResponseModel {
	int? code;
	String? message;
	List<Data>? data;


	ProfileDocumentLockerResponseModel({this.code, this.message, this.data,});

	ProfileDocumentLockerResponseModel.fromJson(Map<String, dynamic> json) {
		code = json['code'];
		message = json['message'];
		if (json['data'] != null) {
			data = <Data>[];
			json['data'].forEach((v) { data!.add(new Data.fromJson(v)); });
		}

	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = new Map<String, dynamic>();
		data['code'] = this.code;
		data['message'] = this.message;
		if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
		
		return data;
	}
}