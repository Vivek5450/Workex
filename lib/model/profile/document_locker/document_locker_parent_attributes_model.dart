import 'package:workex_jobs_flutter/model/profile/document_locker/document_locker_child_attributes_model.dart';
import 'package:workex_jobs_flutter/model/profile/document_locker/document_locker_market_place_model.dart';

class ParentAttributes {
	String? id;
	String? attributeCode;
	String? attributeLevel;
	String? displayValue;
	String? longDesc;
	int? order;
	String? iconUrl;
	MarketplaceCategory? marketplaceCategory;
	String? dataType;
	List<ChildAttributes>? childAttributes;
	bool? editableInMarketplace;
	bool? canBeVerified;
	bool? enableAutoVerification;
	String? formStatus;
	String? statusText;
	String? androidStatus;
	List<dynamic>? values;
	int? percentageCompleted;
	String? percentageCompletedText;
	int? totalAttr;
	int? totalCompleted;
	String? renderType;

	ParentAttributes({this.id, this.attributeCode, this.attributeLevel, this.displayValue, this.longDesc, this.order, this.iconUrl, this.marketplaceCategory, this.dataType, this.childAttributes, this.editableInMarketplace, this.canBeVerified, this.enableAutoVerification, this.formStatus, this.statusText, this.androidStatus, this.values, this.percentageCompleted, this.percentageCompletedText, this.totalAttr, this.totalCompleted, this.renderType});

	ParentAttributes.fromJson(Map<String, dynamic> json) {
		id = json['id'];
		attributeCode = json['attribute_code'];
		attributeLevel = json['attribute_level'];
		displayValue = json['display_value'];
		longDesc = json['long_desc'];
		order = json['order'];
		iconUrl = json['icon_url'];
		marketplaceCategory = json['marketplace_category'] != null ? new MarketplaceCategory.fromJson(json['marketplace_category']) : null;
		dataType = json['data_type'];
		if (json['child_attributes'] != null) {
			childAttributes = <ChildAttributes>[];
			json['child_attributes'].forEach((v) { childAttributes!.add(new ChildAttributes.fromJson(v)); });
		}
		editableInMarketplace = json['editable_in_marketplace'];
		canBeVerified = json['can_be_verified'];
		enableAutoVerification = json['enable_auto_verification'];
		formStatus = json['form_status'];
		statusText = json['status_text'];
		androidStatus = json['android_status'];
		if (json['values'] != null) {
			values = <dynamic>[];
			json['values'].forEach((v) { values!.add(v); });
		}
		percentageCompleted = json['percentage_completed'];
		percentageCompletedText = json['percentage_completed_text'];
		totalAttr = json['total_attr'];
		totalCompleted = json['total_completed'];
		renderType = json['render_type'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = new Map<String, dynamic>();
		data['id'] = this.id;
		data['attribute_code'] = this.attributeCode;
		data['attribute_level'] = this.attributeLevel;
		data['display_value'] = this.displayValue;
		data['long_desc'] = this.longDesc;
		data['order'] = this.order;
		data['icon_url'] = this.iconUrl;
		if (this.marketplaceCategory != null) {
      data['marketplace_category'] = this.marketplaceCategory!.toJson();
    }
		data['data_type'] = this.dataType;
		if (this.childAttributes != null) {
      data['child_attributes'] = this.childAttributes!.map((v) => v.toJson()).toList();
    }
		data['editable_in_marketplace'] = this.editableInMarketplace;
		data['can_be_verified'] = this.canBeVerified;
		data['enable_auto_verification'] = this.enableAutoVerification;
		data['form_status'] = this.formStatus;
		data['status_text'] = this.statusText;
		data['android_status'] = this.androidStatus;
		if (this.values != null) {
      data['values'] = this.values!.map((v) => v.toJson()).toList();
    }
		data['percentage_completed'] = this.percentageCompleted;
		data['percentage_completed_text'] = this.percentageCompletedText;
		data['total_attr'] = this.totalAttr;
		data['total_completed'] = this.totalCompleted;
		data['render_type'] = this.renderType;
		return data;
	}
}