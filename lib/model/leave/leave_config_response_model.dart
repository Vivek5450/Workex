class LeaveConfigResponseModel {
  dynamic code;
  String? message;
  List<Data>? data;

  LeaveConfigResponseModel({this.code, this.message, this.data});

  LeaveConfigResponseModel.fromJson(Map<String, dynamic> json) {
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? id;
  String? employeeLeaveType;
  String? name;
  dynamic leaveBalances;
  String? description;

  Data(
      {this.id,
      this.employeeLeaveType,
      this.name,
      this.leaveBalances,
      this.description});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeLeaveType = json['employee_leave_type'];
    name = json['name'];
    leaveBalances = json['leave_balances'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['employee_leave_type'] = employeeLeaveType;
    data['name'] = name;
    data['leave_balances'] = leaveBalances;
    data['description'] = description;
    return data;
  }
}
