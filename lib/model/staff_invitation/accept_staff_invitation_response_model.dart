import 'package:workex_jobs_flutter/model/hrms_login/hrms_login_response_model.dart';

class AcceptStaffInvitationResponseModel {
  final int? code;
  final String? message;
  final AcceptStaffInvitationData? data;

  AcceptStaffInvitationResponseModel({
    this.code,
    this.message,
    this.data,
  });

  factory AcceptStaffInvitationResponseModel.fromJson(Map<String, dynamic> json) {
    return AcceptStaffInvitationResponseModel(
      code: json['code'],
      message: json['message'],
      data: json['data'] != null ? AcceptStaffInvitationData.fromJson(json['data']) : null,
    );
  }
}

class AcceptStaffInvitationData {
  final Tokens? tokens;
  final Employee? employee;

  AcceptStaffInvitationData({
    this.tokens,
    this.employee,
  });

  factory AcceptStaffInvitationData.fromJson(Map<String, dynamic> json) {
    return AcceptStaffInvitationData(
      tokens: json['tokens'] != null ? Tokens.fromJson(json['tokens']) : null,
      employee: json['employee'] != null ? Employee.fromJson(json['employee']) : null,
    );
  }
}

class Tokens {
  final MagnetoTokens? magnetoTokens;
  final HrTokens? hrTokens;

  Tokens({
    this.magnetoTokens,
    this.hrTokens,
  });

  factory Tokens.fromJson(Map<String, dynamic> json) {
    return Tokens(
      magnetoTokens: json['magneto_tokens'] != null ? MagnetoTokens.fromJson(json['magneto_tokens']) : null,
      hrTokens: json['hr_tokens'] != null ? HrTokens.fromJson(json['hr_tokens']) : null,
    );
  }
}



class User {
  final String? userId;
  final String? name;
  final String? profilePicUrl;
  final bool? isNew;
  final String? email;
  final int? onboardingState;
  final bool? isOnboardingCompleted;
  final Address? address;

  User({
    this.userId,
    this.name,
    this.profilePicUrl,
    this.isNew,
    this.email,
    this.onboardingState,
    this.isOnboardingCompleted,
    this.address,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userId: json['user_id'],
      name: json['name'],
      profilePicUrl: json['profile_pic_url'],
      isNew: json['is_new'],
      email: json['email'],
      onboardingState: json['onboarding_state'],
      isOnboardingCompleted: json['is_onboarding_completed'],
      address: json['address'] != null ? Address.fromJson(json['address']) : null,
    );
  }
}

class Address {
  final GeoCoordinate? geoCoordinate;

  Address({
    this.geoCoordinate,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      geoCoordinate: json['geoCoordinate'] != null ? GeoCoordinate.fromJson(json['geoCoordinate']) : null,
    );
  }
}

class GeoCoordinate {
  GeoCoordinate();

  factory GeoCoordinate.fromJson(Map<String, dynamic> json) {
    return GeoCoordinate(); // Add fields if any are added later
  }
}

class Employee {
  final String? id;
  final String? companyId;
  final String? employmentType;
  final EmployeeUser? user;
  final String? employeeCode;
  final String? ppUrl;
  final String? ppThumbnail;
  final String? userRole;
  final Designation? designation;
  final String? employmentDurationType;
  final String? joiningDate;
  final String? employeeHeaderGroupId;
  final String? status;

  Employee({
    this.id,
    this.companyId,
    this.employmentType,
    this.user,
    this.employeeCode,
    this.ppUrl,
    this.ppThumbnail,
    this.userRole,
    this.designation,
    this.employmentDurationType,
    this.joiningDate,
    this.employeeHeaderGroupId,
    this.status,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'],
      companyId: json['company_id'],
      employmentType: json['employment_type'],
      user: json['user'] != null ? EmployeeUser.fromJson(json['user']) : null,
      employeeCode: json['employee_code'],
      ppUrl: json['pp_url'],
      ppThumbnail: json['pp_thumbnail'],
      userRole: json['user_role'],
      designation: json['designation'] != null ? Designation.fromJson(json['designation']) : null,
      employmentDurationType: json['employment_duration_type'],
      joiningDate: json['joining_date'],
      employeeHeaderGroupId: json['employee_header_group_id'],
      status: json['status'],
    );
  }
}

class EmployeeUser {
  final String? id;
  final String? name;
  final String? gender;
  final String? mongoUserId;
  final String? ppUrl;
  final String? ppThumbnail;

  EmployeeUser({
    this.id,
    this.name,
    this.gender,
    this.mongoUserId,
    this.ppUrl,
    this.ppThumbnail,
  });

  factory EmployeeUser.fromJson(Map<String, dynamic> json) {
    return EmployeeUser(
      id: json['id'],
      name: json['name'],
      gender: json['gender'],
      mongoUserId: json['mongo_user_id'],
      ppUrl: json['pp_url'],
      ppThumbnail: json['pp_thumbnail'],
    );
  }
}

class Designation {
  final String? id;
  final String? name;
  final String? displayName;
  final String? department;
  final String? code;

  Designation({
    this.id,
    this.name,
    this.displayName,
    this.department,
    this.code,
  });

  factory Designation.fromJson(Map<String, dynamic> json) {
    return Designation(
      id: json['id'],
      name: json['name'],
      displayName: json['display_name'],
      department: json['department'],
      code: json['code'],
    );
  }
}
