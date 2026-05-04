import 'package:workex_jobs_flutter/model/profile/document_locker/document_locker_parent_attributes_model.dart';

class Data {
	String? id;
	String? categoryCode;
	String? displayValue;
	String? categoryIconUrl;
	String? iconUrl;
	String? description;
	List<ParentAttributes>? parentAttributes;
	String? statusText;
	String? androidStatus;
	dynamic percentageCompleted;
	String? percentageCompletedText;

	Data({this.id, this.categoryCode, this.displayValue, this.categoryIconUrl, this.iconUrl, this.description, this.parentAttributes, this.statusText, this.androidStatus, this.percentageCompleted, this.percentageCompletedText});

	Data.fromJson(Map<String, dynamic> json) {
		id = json['id'];
		categoryCode = json['category_code'];
		displayValue = json['display_value'];
		categoryIconUrl = json['category_icon_url'];
		iconUrl = json['icon_url'];
		description = json['description'];
		if (json['parent_attributes'] != null) {
			parentAttributes = <ParentAttributes>[];
			json['parent_attributes'].forEach((v) { parentAttributes!.add(new ParentAttributes.fromJson(v)); });
		}
		statusText = json['status_text'];
		androidStatus = json['android_status'];
		percentageCompleted = json['percentage_completed'];
		percentageCompletedText = json['percentage_completed_text'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = new Map<String, dynamic>();
		data['id'] = this.id;
		data['category_code'] = this.categoryCode;
		data['display_value'] = this.displayValue;
		data['category_icon_url'] = this.categoryIconUrl;
		data['icon_url'] = this.iconUrl;
		data['description'] = this.description;
		if (this.parentAttributes != null) {
      data['parent_attributes'] = this.parentAttributes!.map((v) => v.toJson()).toList();
    }
		data['status_text'] = this.statusText;
		data['android_status'] = this.androidStatus;
		data['percentage_completed'] = this.percentageCompleted;
		data['percentage_completed_text'] = this.percentageCompletedText;
		return data;
	}
}