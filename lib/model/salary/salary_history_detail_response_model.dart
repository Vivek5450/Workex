class SalaryHistoryDetailResponseModel {
  int? code;
  String? message;
  Data? data;

  SalaryHistoryDetailResponseModel({this.code, this.message, this.data});

  SalaryHistoryDetailResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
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
  String? ruleId;
  RuleParameters? ruleParameters;
  String? administrativeDivisionCode;
  List<ComponentData>? componentData;

  Data(
      {this.ruleId,
        this.ruleParameters,
        this.administrativeDivisionCode,
        this.componentData});

  Data.fromJson(Map<String, dynamic> json) {
    ruleId = json['rule_id'];
    ruleParameters = json['rule_parameters'] != null
        ? new RuleParameters.fromJson(json['rule_parameters'])
        : null;
    administrativeDivisionCode = json['administrative_division_code'];
    if (json['component_data'] != null) {
      componentData = <ComponentData>[];
      json['component_data'].forEach((v) {
        componentData!.add(new ComponentData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['rule_id'] = this.ruleId;
    if (this.ruleParameters != null) {
      data['rule_parameters'] = this.ruleParameters!.toJson();
    }
    data['administrative_division_code'] = this.administrativeDivisionCode;
    if (this.componentData != null) {
      data['component_data'] =
          this.componentData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RuleParameters {
  String? zone;
  String? category;
  String? employmentClass;
  String? designationGrade;

  RuleParameters(
      {this.zone, this.category, this.employmentClass, this.designationGrade});

  RuleParameters.fromJson(Map<String, dynamic> json) {
    zone = json['zone'];
    category = json['category'];
    employmentClass = json['employment_class'];
    designationGrade = json['designation_grade'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['zone'] = this.zone;
    data['category'] = this.category;
    data['employment_class'] = this.employmentClass;
    data['designation_grade'] = this.designationGrade;
    return data;
  }
}

class ComponentData {
  String? displayGroupName;
  String? displayValue;
  int? displayGroupRanking;
  List<Values>? values;

  ComponentData(
      {this.displayGroupName,
        this.displayValue,
        this.displayGroupRanking,
        this.values});

  ComponentData.fromJson(Map<String, dynamic> json) {
    displayGroupName = json['display_group_name'];
    displayValue = json['display_value'];
    displayGroupRanking = json['display_group_ranking'];
    if (json['values'] != null) {
      values = <Values>[];
      json['values'].forEach((v) {
        values!.add(new Values.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['display_group_name'] = this.displayGroupName;
    data['display_value'] = this.displayValue;
    data['display_group_ranking'] = this.displayGroupRanking;
    if (this.values != null) {
      data['values'] = this.values!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Values {
  int? amount;
  String? salaryComponentCode;
  String? displayName;
  String? displayGroupName;
  String? defaultConfigurationType;
  String? currencyId;
  bool? defaultTaxable;
  String? salaryOperation;
  bool? isEditable;
  bool? showInBreakup;
  int? withinGroupComponentRanking;

  Values(
      {this.amount,
        this.salaryComponentCode,
        this.displayName,
        this.displayGroupName,
        this.defaultConfigurationType,
        this.currencyId,
        this.defaultTaxable,
        this.salaryOperation,
        this.isEditable,
        this.showInBreakup,
        this.withinGroupComponentRanking});

  Values.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    salaryComponentCode = json['salary_component_code'];
    displayName = json['display_name'];
    displayGroupName = json['display_group_name'];
    defaultConfigurationType = json['default_configuration_type'];
    currencyId = json['currency_id'];
    defaultTaxable = json['default_taxable'];
    salaryOperation = json['salary_operation'];
    isEditable = json['is_editable'];
    showInBreakup = json['show_in_breakup'];
    withinGroupComponentRanking = json['within_group_component_ranking'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['amount'] = this.amount;
    data['salary_component_code'] = this.salaryComponentCode;
    data['display_name'] = this.displayName;
    data['display_group_name'] = this.displayGroupName;
    data['default_configuration_type'] = this.defaultConfigurationType;
    data['currency_id'] = this.currencyId;
    data['default_taxable'] = this.defaultTaxable;
    data['salary_operation'] = this.salaryOperation;
    data['is_editable'] = this.isEditable;
    data['show_in_breakup'] = this.showInBreakup;
    data['within_group_component_ranking'] = this.withinGroupComponentRanking;
    return data;
  }
}