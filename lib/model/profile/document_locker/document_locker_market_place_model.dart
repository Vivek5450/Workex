class MarketplaceCategory {
	String? id;
	String? categoryCode;
	String? displayValue;
	String? categoryIconUrl;
	String? description;
	String? formDescription;

	MarketplaceCategory({this.id, this.categoryCode, this.displayValue, this.categoryIconUrl, this.description, this.formDescription});

	MarketplaceCategory.fromJson(Map<String, dynamic> json) {
		id = json['id'];
		categoryCode = json['category_code'];
		displayValue = json['display_value'];
		categoryIconUrl = json['category_icon_url'];
		description = json['description'];
		formDescription = json['form_description'];
	}

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = new Map<String, dynamic>();
		data['id'] = this.id;
		data['category_code'] = this.categoryCode;
		data['display_value'] = this.displayValue;
		data['category_icon_url'] = this.categoryIconUrl;
		data['description'] = this.description;
		data['form_description'] = this.formDescription;
		return data;
	}
}