class RequestedResignationDetailResponseModel {
  int? code;
  String? message;
  Data? data;

  RequestedResignationDetailResponseModel({this.code, this.message, this.data});

  RequestedResignationDetailResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? lastWorkingDate;
  String? id;
  String? offBoardingStatus;
  String? initiatedBy;
  String? lastUpdatedByRole;
  Employee? employee;
  String? reason;
  String? createdAt;
  bool? isActive;
  bool? isDeleted;

  Data(
      {this.lastWorkingDate,
        this.id,
        this.offBoardingStatus,
        this.initiatedBy,
        this.lastUpdatedByRole,
        this.employee,
        this.reason,
        this.createdAt,
        this.isActive,
        this.isDeleted});

  Data.fromJson(Map<String, dynamic> json) {
    lastWorkingDate = json['last_working_date'];
    id = json['id'];
    offBoardingStatus = json['off_boarding_status'];
    initiatedBy = json['initiated_by'];
    lastUpdatedByRole = json['last_updated_by_role'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    reason = json['reason'];
    createdAt = json['created_at'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['last_working_date'] = this.lastWorkingDate;
    data['id'] = this.id;
    data['off_boarding_status'] = this.offBoardingStatus;
    data['initiated_by'] = this.initiatedBy;
    data['last_updated_by_role'] = this.lastUpdatedByRole;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    data['reason'] = this.reason;
    data['created_at'] = this.createdAt;
    data['is_active'] = this.isActive;
    data['is_deleted'] = this.isDeleted;
    return data;
  }
}

class Employee {
  String? id;
  String? name;
  User? user;
  String? ppUrl;
  Designation? designation;

  Employee({this.id, this.name, this.user, this.ppUrl, this.designation});

  Employee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    ppUrl = json['pp_url'];
    designation = json['designation'] != null
        ? new Designation.fromJson(json['designation'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['pp_url'] = this.ppUrl;
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    return data;
  }
}

class User {
  String? id;
  String? name;
  String? ppUrl;
  String? mobile;

  User({this.id, this.name, this.ppUrl, this.mobile});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    ppUrl = json['pp_url'];
    mobile = json['mobile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['pp_url'] = this.ppUrl;
    data['mobile'] = this.mobile;
    return data;
  }
}

class Designation {
  String? displayName;

  Designation({this.displayName});

  Designation.fromJson(Map<String, dynamic> json) {
    displayName = json['display_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['display_name'] = this.displayName;
    return data;
  }
}