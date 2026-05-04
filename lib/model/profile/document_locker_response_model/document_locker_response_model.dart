class DocumentLockerResponseModel {
  int? code;
  String? message;
  List<Data>? data;

  DocumentLockerResponseModel({this.code, this.message, this.data});

  DocumentLockerResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['code'] = this.code;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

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

  Data({
    this.id,
    this.categoryCode,
    this.displayValue,
    this.categoryIconUrl,
    this.iconUrl,
    this.description,
    this.parentAttributes,
    this.statusText,
    this.androidStatus,
    this.percentageCompleted,
    this.percentageCompletedText,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryCode = json['category_code'];
    displayValue = json['display_value'];
    categoryIconUrl = json['category_icon_url'];
    iconUrl = json['icon_url'];
    description = json['description'];
    if (json['parent_attributes'] != null) {
      parentAttributes = <ParentAttributes>[];
      json['parent_attributes'].forEach((v) {
        parentAttributes!.add(ParentAttributes.fromJson(v));
      });
    }
    statusText = json['status_text'];
    androidStatus = json['android_status'];
    percentageCompleted = json['percentage_completed'];
    percentageCompletedText = json['percentage_completed_text'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = this.id;
    data['category_code'] = this.categoryCode;
    data['display_value'] = this.displayValue;
    data['category_icon_url'] = this.categoryIconUrl;
    data['icon_url'] = this.iconUrl;
    data['description'] = this.description;
    if (this.parentAttributes != null) {
      data['parent_attributes'] =
          this.parentAttributes!.map((v) => v.toJson()).toList();
    }
    data['status_text'] = this.statusText;
    data['android_status'] = this.androidStatus;
    data['percentage_completed'] = this.percentageCompleted;
    data['percentage_completed_text'] = this.percentageCompletedText;
    return data;
  }
}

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
  dynamic percentageCompleted;
  String? percentageCompletedText;
  dynamic totalAttr;
  dynamic totalCompleted;
  String? renderType;

  ParentAttributes({
    this.id,
    this.attributeCode,
    this.attributeLevel,
    this.displayValue,
    this.longDesc,
    this.order,
    this.iconUrl,
    this.marketplaceCategory,
    this.dataType,
    this.childAttributes,
    this.editableInMarketplace,
    this.canBeVerified,
    this.enableAutoVerification,
    this.formStatus,
    this.statusText,
    this.androidStatus,
    this.values,
    this.percentageCompleted,
    this.percentageCompletedText,
    this.totalAttr,
    this.totalCompleted,
    this.renderType,
  });

  ParentAttributes.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    attributeCode = json['attribute_code'];
    attributeLevel = json['attribute_level'];
    displayValue = json['display_value'];
    longDesc = json['long_desc'];
    order = json['order'];
    iconUrl = json['icon_url'];
    marketplaceCategory = json['marketplace_category'] != null
        ? MarketplaceCategory.fromJson(json['marketplace_category'])
        : null;
    dataType = json['data_type'];
    if (json['child_attributes'] != null) {
      childAttributes = <ChildAttributes>[];
      json['child_attributes'].forEach((v) {
        childAttributes!.add(ChildAttributes.fromJson(v));
      });
    }
    editableInMarketplace = json['editable_in_marketplace'];
    canBeVerified = json['can_be_verified'];
    enableAutoVerification = json['enable_auto_verification'];
    formStatus = json['form_status'];
    statusText = json['status_text'];
    androidStatus = json['android_status'];
    values = json['values'] != null ? List<dynamic>.from(json['values']) : null;
    percentageCompleted = json['percentage_completed'];
    percentageCompletedText = json['percentage_completed_text'];
    totalAttr = json['total_attr'];
    totalCompleted = json['total_completed'];
    renderType = json['render_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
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
      data['child_attributes'] =
          this.childAttributes!.map((v) => v.toJson()).toList();
    }
    data['editable_in_marketplace'] = this.editableInMarketplace;
    data['can_be_verified'] = this.canBeVerified;
    data['enable_auto_verification'] = this.enableAutoVerification;
    data['form_status'] = this.formStatus;
    data['status_text'] = this.statusText;
    data['android_status'] = this.androidStatus;
    if (this.values != null) {
      data['values'] = this.values;
    }
    data['percentage_completed'] = this.percentageCompleted;
    data['percentage_completed_text'] = this.percentageCompletedText;
    data['total_attr'] = this.totalAttr;
    data['total_completed'] = this.totalCompleted;
    data['render_type'] = this.renderType;
    return data;
  }
}

class MarketplaceCategory {
  String? id;
  String? categoryCode;
  String? displayValue;
  String? categoryIconUrl;
  String? description;
  String? formDescription;

  MarketplaceCategory({
    this.id,
    this.categoryCode,
    this.displayValue,
    this.categoryIconUrl,
    this.description,
    this.formDescription,
  });

  MarketplaceCategory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    categoryCode = json['category_code'];
    displayValue = json['display_value'];
    categoryIconUrl = json['category_icon_url'];
    description = json['description'];
    formDescription = json['form_description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = this.id;
    data['category_code'] = this.categoryCode;
    data['display_value'] = this.displayValue;
    data['category_icon_url'] = this.categoryIconUrl;
    data['description'] = this.description;
    data['form_description'] = this.formDescription;
    return data;
  }
}

class ChildAttributes {
  String? id;
  String? attributeCode;
  String? attributeLevel;
  String? displayValue;
  String? longDesc;
  int? order;
  String? iconUrl;
  String? dataType;
  String? value;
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
  String? statusText;

  ChildAttributes({
    this.id,
    this.attributeCode,
    this.attributeLevel,
    this.displayValue,
    this.longDesc,
    this.order,
    this.iconUrl,
    this.dataType,
    this.value,
    this.editableInMarketplace,
    this.canBeVerified,
    this.enableAutoVerification,
    this.isVisible,
    this.formRequired,
    this.renderType,
    this.regexValidation,
    this.suggestion,
    this.hintText,
    this.enumCsv,
    this.statusText,
  });

  ChildAttributes.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    attributeCode = json['attribute_code'];
    attributeLevel = json['attribute_level'];
    displayValue = json['display_value'];
    longDesc = json['long_desc'];
    order = json['order'];
    iconUrl = json['icon_url'];
    dataType = json['data_type'];
    value = json['value'];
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
    statusText = json['status_text'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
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
    data['status_text'] = this.statusText;
    return data;
  }
}
