class ChildAttributes {
	String? id;
	String? attributeCode;
	String? attributeLevel;
	String? displayValue;
	String? longDesc;
	int? order;
	String? iconUrl;
	String? dataType;
	bool? editableInMarketplace;
	bool? canBeVerified;
	bool? enableAutoVerification;
	bool? isVisible;
	bool? formRequired;
	String? renderType;
	String? regexValidation;
	String? suggestion;
	String? hintText;
	String? enumCsv;

	ChildAttributes({this.id, this.attributeCode, this.attributeLevel, this.displayValue, this.longDesc, this.order, this.iconUrl, this.dataType, this.editableInMarketplace, this.canBeVerified, this.enableAutoVerification, this.isVisible, this.formRequired, this.renderType, this.regexValidation, this.suggestion, this.hintText, this.enumCsv});

	ChildAttributes.fromJson(Map<String, dynamic> json) {
		id = json['id'];
		attributeCode = json['attribute_code'];
		attributeLevel = json['attribute_level'];
		displayValue = json['display_value'];
		longDesc = json['long_desc'];
		order = json['order'];
		iconUrl = json['icon_url'];
		dataType = json['data_type'];
		editableInMarketplace = json['editable_in_marketplace'];
		canBeVerified = json['can_be_verified'];
		enableAutoVerification = json['enable_auto_verification'];
		isVisible = json['is_visible'];
		formRequired = json['form_required'];
		renderType = json['render_type'];
		regexValidation = json['regex_validation'];
		suggestion = json['suggestion'];
		hintText = json['hint_text'];
		enumCsv = json['enum_csv'];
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
		data['data_type'] = this.dataType;
		data['editable_in_marketplace'] = this.editableInMarketplace;
		data['can_be_verified'] = this.canBeVerified;
		data['enable_auto_verification'] = this.enableAutoVerification;
		data['is_visible'] = this.isVisible;
		data['form_required'] = this.formRequired;
		data['render_type'] = this.renderType;
		data['regex_validation'] = this.regexValidation;
		data['suggestion'] = this.suggestion;
		data['hint_text'] = this.hintText;
		data['enum_csv'] = this.enumCsv;
		return data;
	}
}