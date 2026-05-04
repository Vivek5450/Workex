class EditProfileResponseModel {
  int? code;
  String? message;
  Data? data;

  EditProfileResponseModel({this.code, this.message, this.data});

  EditProfileResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? id;
  String? companyId;
  Designation? designation;
  String? employmentType;
  User? user;
  String? userRole;
  String? employeeCode;
  String? status;
  String? ppUrl;
  String? ppThumbnail;

  Data(
      {this.id,
        this.companyId,
        this.designation,
        this.employmentType,
        this.user,
        this.userRole,
        this.employeeCode,
        this.status,
        this.ppUrl,
        this.ppThumbnail});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    designation = json['designation'] != null
        ? new Designation.fromJson(json['designation'])
        : null;
    employmentType = json['employment_type'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    userRole = json['user_role'];
    employeeCode = json['employee_code'];
    status = json['status'];
    ppUrl = json['pp_url'];
    ppThumbnail = json['pp_thumbnail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    if (designation != null) {
      data['designation'] = designation!.toJson();
    }
    data['employment_type'] = employmentType;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['user_role'] = userRole;
    data['employee_code'] = employeeCode;
    data['status'] = status;
    data['pp_url'] = ppUrl;
    data['pp_thumbnail'] = ppThumbnail;
    return data;
  }
}

class Designation {
  String? id;
  String? name;
  String? displayName;
  String? department;
  String? code;

  Designation(
      {this.id, this.name, this.displayName, this.department, this.code});

  Designation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    displayName = json['display_name'];
    department = json['department'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['display_name'] = displayName;
    data['department'] = department;
    data['code'] = code;
    return data;
  }
}

class User {
  String? id;
  String? mongoUserId;
  String? gender;
  String? ppUrl;
  String? ppThumbnail;
  String? name;
  String? mobileNo;
  String? email;

  User(
      {this.id,
        this.mongoUserId,
        this.gender,
        this.ppUrl,
        this.ppThumbnail,
        this.name,
        this.mobileNo,
        this.email});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    mongoUserId = json['mongo_user_id'];
    gender = json['gender'];
    ppUrl = json['pp_url'];
    ppThumbnail = json['pp_thumbnail'];
    name = json['name'];
    mobileNo = json['mobile_no'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['mongo_user_id'] = mongoUserId;
    data['gender'] = gender;
    data['pp_url'] = ppUrl;
    data['pp_thumbnail'] = ppThumbnail;
    data['name'] = name;
    data['mobile_no'] = mobileNo;
    data['email'] = email;
    return data;
  }
}