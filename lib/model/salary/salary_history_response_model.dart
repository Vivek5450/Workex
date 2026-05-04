class SalaryHistoryResponseModel {
  final int code;
  final String message;
  final List<Data> data;
  final Map<String, dynamic> meta;

  SalaryHistoryResponseModel({
    required this.code,
    required this.message,
    required this.data,
    required this.meta,
  });

  factory SalaryHistoryResponseModel.fromJson(Map<String, dynamic> json) {
    return SalaryHistoryResponseModel(
      code: json['code'],
      message: json['message'],
      data: (json['data'] as List<dynamic>)
          .map((e) => Data.fromJson(e))
          .toList(),
      meta: json['meta'] ?? {},
    );
  }
}

class Data {
  final double WXC;
  final double WXI;
  final List<SalaryComponent> components;
  final String revisedOn;
  final String effectiveDate;
  final String id;

  Data({
    required this.WXC,
    required this.WXI,
    required this.components,
    required this.revisedOn,
    required this.effectiveDate,
    required this.id,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      WXC: json['WXC'].toDouble(),
      WXI: json['WXI'].toDouble(),
      components: (json['components'] as List<dynamic>)
          .map((e) => SalaryComponent.fromJson(e))
          .toList(),
      revisedOn: json['revised_on'],
      effectiveDate: json['effective_date'],
      id: json['id'],
    );
  }
}

class SalaryComponent {
  final double amount;
  final String salaryComponentCode;
  final String displayName;
  final String displayGroupName;
  final String defaultConfigurationType;
  final String currencyId;
  final bool defaultTaxable;
  final String salaryOperation;
  final bool isEditable;

  SalaryComponent({
    required this.amount,
    required this.salaryComponentCode,
    required this.displayName,
    required this.displayGroupName,
    required this.defaultConfigurationType,
    required this.currencyId,
    required this.defaultTaxable,
    required this.salaryOperation,
    required this.isEditable,
  });

  factory SalaryComponent.fromJson(Map<String, dynamic> json) {
    return SalaryComponent(
      amount: json['amount'].toDouble(),
      salaryComponentCode: json['salary_component_code'],
      displayName: json['display_name'],
      displayGroupName: json['display_group_name'],
      defaultConfigurationType: json['default_configuration_type'],
      currencyId: json['currency_id'],
      defaultTaxable: json['default_taxable'],
      salaryOperation: json['salary_operation'],
      isEditable: json['is_editable'],
    );
  }
}
