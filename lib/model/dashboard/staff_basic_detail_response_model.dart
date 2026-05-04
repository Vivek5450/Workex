class StaffBasicDetailsResponseModel {
  dynamic code;
  String? message;
  Data? data;

  StaffBasicDetailsResponseModel({this.code, this.message, this.data});

  StaffBasicDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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
  AttendanceConfig? attendanceConfig;
  PayrollConfig? payrollConfig;
  BasicDetails? basicDetails;
  dynamic employeeRating;
  TodaysAttendance? todaysAttendance;
  Offboarding? offboarding;
  List<ShiftData>? shiftData;

  Data(
      {this.attendanceConfig,
        this.payrollConfig,
        this.basicDetails,
        this.employeeRating,
        this.todaysAttendance,
        this.offboarding,
        this.shiftData});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceConfig = json['attendance_config'] != null
        ? AttendanceConfig.fromJson(json['attendance_config'])
        : null;
    payrollConfig = json['payroll_config'] != null
        ? PayrollConfig.fromJson(json['payroll_config'])
        : null;
    basicDetails = json['basic_details'] != null
        ? BasicDetails.fromJson(json['basic_details'])
        : null;
    employeeRating = json['employee_rating'];
    todaysAttendance = json['todays_attendance'] != null
        ? TodaysAttendance.fromJson(json['todays_attendance'])
        : null;
    offboarding = json['offboarding'] != null
        ? Offboarding.fromJson(json['offboarding'])
        : null;
    if (json['shift_data'] != null) {
      shiftData = <ShiftData>[];
      json['shift_data'].forEach((v) {
        shiftData!.add(ShiftData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (attendanceConfig != null) {
      data['attendance_config'] = attendanceConfig!.toJson();
    }
    if (payrollConfig != null) {
      data['payroll_config'] = payrollConfig!.toJson();
    }
    if (basicDetails != null) {
      data['basic_details'] = basicDetails!.toJson();
    }
    data['employee_rating'] = employeeRating;
    if (todaysAttendance != null) {
      data['todays_attendance'] = todaysAttendance!.toJson();
    }
    if (offboarding != null) {
      data['offboarding'] = offboarding!.toJson();
    }
    if (shiftData != null) {
      data['shift_data'] = shiftData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AttendanceConfig {
  String? id;
  dynamic numberOfClockInInADay;
  String? attendanceMode;
  List<dynamic>? offDays;
  String? inTime;
  String? outTime;
  bool? restrictedLocation;
  AttendanceMetaConfiguration? attendanceMetaConfiguration;
  bool? isPhoto;
  bool? isLatLon;
  bool? isQrCode;
  bool? isCrn;
  String? crn;
  bool? isFaceRegistered;
  bool? allowedSelfMarking;
  AttendanceStats? attendanceStats;

  AttendanceConfig(
      {this.id,
        this.numberOfClockInInADay,
        this.attendanceMode,
        this.offDays,
        this.inTime,
        this.outTime,
        this.restrictedLocation,
        this.attendanceMetaConfiguration,
        this.isPhoto,
        this.isLatLon,
        this.isQrCode,
        this.isCrn,
        this.crn,
        this.isFaceRegistered,
        this.allowedSelfMarking,
        this.attendanceStats});

  AttendanceConfig.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    numberOfClockInInADay = json['number_of_clock_in_in_a_day'];
    attendanceMode = json['attendance_mode'];
    if (json['off_days'] != null) {
      offDays = <dynamic>[];
      json['off_days'].forEach((v) {
        offDays!.add(v);
      });
    }
    inTime = json['in_time'];
    outTime = json['out_time'];
    restrictedLocation = json['restricted_location'];
    attendanceMetaConfiguration = json['attendance_meta_configuration'] != null
        ? AttendanceMetaConfiguration.fromJson(
        json['attendance_meta_configuration'])
        : null;
    isPhoto = json['is_photo'];
    isLatLon = json['is_lat_lon'];
    isQrCode = json['is_qr_code'];
    isCrn = json['is_crn'];
    crn = json['crn'];
    isFaceRegistered = json['is_face_registered'];
    allowedSelfMarking = json['allowed_self_marking'];
    attendanceStats = json['attendance_stats'] != null
        ? AttendanceStats.fromJson(json['attendance_stats'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['number_of_clock_in_in_a_day'] = numberOfClockInInADay;
    data['attendance_mode'] = attendanceMode;
    if (offDays != null) {
      data['off_days'] = offDays!.map((v) => v.toJson()).toList();
    }
    data['in_time'] = inTime;
    data['out_time'] = outTime;
    data['restricted_location'] = restrictedLocation;
    if (attendanceMetaConfiguration != null) {
      data['attendance_meta_configuration'] =
          attendanceMetaConfiguration!.toJson();
    }
    data['is_photo'] = isPhoto;
    data['is_lat_lon'] = isLatLon;
    data['is_qr_code'] = isQrCode;
    data['is_crn'] = isCrn;
    data['crn'] = crn;
    data['is_face_registered'] = isFaceRegistered;
    data['allowed_self_marking'] = allowedSelfMarking;
    if (attendanceStats != null) {
      data['attendance_stats'] = attendanceStats!.toJson();
    }
    return data;
  }
}

class AttendanceMetaConfiguration {
  String? attendanceMode;
  bool? restrictedLocation;
  dynamic attendanceRadius;
  String? id;
  bool? isPhoto;
  bool? isLatLon;
  bool? isQrCode;
  bool? isCrn;
  bool? allowBackCamera;
  dynamic timeAdherence;
  bool? autoClockOut;
  bool? regularisationReminder;
  bool? allowWeeklyOffMarking;

  AttendanceMetaConfiguration(
      {this.attendanceMode,
        this.restrictedLocation,
        this.attendanceRadius,
        this.id,
        this.isPhoto,
        this.isLatLon,
        this.isQrCode,
        this.isCrn,
        this.allowBackCamera,
        this.timeAdherence,
        this.autoClockOut,
        this.regularisationReminder,
        this.allowWeeklyOffMarking});

  AttendanceMetaConfiguration.fromJson(Map<String, dynamic> json) {
    attendanceMode = json['attendance_mode'];
    restrictedLocation = json['restricted_location'];
    attendanceRadius = json['attendance_radius'];
    id = json['id'];
    isPhoto = json['is_photo'];
    isLatLon = json['is_lat_lon'];
    isQrCode = json['is_qr_code'];
    isCrn = json['is_crn'];
    allowBackCamera = json['allow_back_camera'];
    timeAdherence = json['time_adherence'];
    autoClockOut = json['auto_clock_out'];
    regularisationReminder = json['regularisation_reminder'];
    allowWeeklyOffMarking = json['allow_weekly_off_marking'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['attendance_mode'] = attendanceMode;
    data['restricted_location'] = restrictedLocation;
    data['attendance_radius'] = attendanceRadius;
    data['id'] = id;
    data['is_photo'] = isPhoto;
    data['is_lat_lon'] = isLatLon;
    data['is_qr_code'] = isQrCode;
    data['is_crn'] = isCrn;
    data['allow_back_camera'] = allowBackCamera;
    data['time_adherence'] = timeAdherence;
    data['auto_clock_out'] = autoClockOut;
    data['regularisation_reminder'] = regularisationReminder;
    data['allow_weekly_off_marking'] = allowWeeklyOffMarking;
    return data;
  }
}

class AttendanceStats {
  dynamic presentDays;
  dynamic absentDays;
  dynamic weeklyOffDays;
  dynamic leaveDays;

  AttendanceStats(
      {this.presentDays, this.absentDays, this.weeklyOffDays, this.leaveDays});

  AttendanceStats.fromJson(Map<String, dynamic> json) {
    presentDays = json['present_days'];
    absentDays = json['absent_days'];
    weeklyOffDays = json['weekly_off_days'];
    leaveDays = json['leave_days'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['present_days'] = presentDays;
    data['absent_days'] = absentDays;
    data['weekly_off_days'] = weeklyOffDays;
    data['leave_days'] = leaveDays;
    return data;
  }
}

class PayrollConfig {
  String? id;
  String? companyId;
  String? employeeId;
  String? payoutType;
  dynamic ctc;
  dynamic salary;
  dynamic hours;
  String? effectiveFromDate;

  PayrollConfig(
      {this.id,
        this.companyId,
        this.employeeId,
        this.payoutType,
        this.ctc,
        this.salary,
        this.hours,
        this.effectiveFromDate});

  PayrollConfig.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    employeeId = json['employee_id'];
    payoutType = json['payout_type'];
    ctc = json['ctc'];
    salary = json['salary'];
    hours = json['hours'];
    effectiveFromDate = json['effective_from_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['employee_id'] = employeeId;
    data['payout_type'] = payoutType;
    data['ctc'] = ctc;
    data['salary'] = salary;
    data['hours'] = hours;
    data['effective_from_date'] = effectiveFromDate;
    return data;
  }
}

class BasicDetails {
  String? name;
  String? status;
  String? id;
  String? userRole;
  Designation? designation;
  Company? company;
  String? joiningDate;
  Branch? branch;
  Department? department;
  Designation? reportingTo;
  String? ppUrl;
  String? payoutType;
  double? ratings;
  User? user;
  String? employeeHeaderGroupId;
  String? employeeCode;

  BasicDetails(
      {this.name,
        this.status,
        this.id,
        this.userRole,
        this.designation,
        this.company,
        this.joiningDate,
        this.branch,
        this.department,
        this.reportingTo,
        this.ppUrl,
        this.payoutType,
        this.ratings,
        this.user,
        this.employeeHeaderGroupId,
        this.employeeCode});

  BasicDetails.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    status = json['status'];
    id = json['id'];
    userRole = json['user_role'];
    designation = json['designation'] != null
        ? Designation.fromJson(json['designation'])
        : null;
    company =
    json['company'] != null ? Company.fromJson(json['company']) : null;
    joiningDate = json['joining_date'];
    branch =
    json['branch'] != null ? Branch.fromJson(json['branch']) : null;
    department = json['department'] != null
        ? Department.fromJson(json['department'])
        : null;
    reportingTo = json['reporting_to'] != null
        ? Designation.fromJson(json['reporting_to'])
        : null;
    ppUrl = json['pp_url'];
    payoutType = json['payout_type'];
    ratings = json['ratings'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    employeeHeaderGroupId = json['employee_header_group_id'];
    employeeCode = json['employee_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['status'] = status;
    data['id'] = id;
    data['user_role'] = userRole;
    if (designation != null) {
      data['designation'] = designation!.toJson();
    }
    if (company != null) {
      data['company'] = company!.toJson();
    }
    data['joining_date'] = joiningDate;
    if (branch != null) {
      data['branch'] = branch!.toJson();
    }
    if (department != null) {
      data['department'] = department!.toJson();
    }
    if (reportingTo != null) {
      data['reporting_to'] = reportingTo!.toJson();
    }
    data['pp_url'] = ppUrl;
    data['payout_type'] = payoutType;
    data['ratings'] = ratings;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['employee_header_group_id'] = employeeHeaderGroupId;
    data['employee_code'] = employeeCode;
    return data;
  }
}

class Designation {
  String? id;
  String? name;

  Designation({this.id, this.name});

  Designation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}

class Company {
  String? id;
  String? popularName;
  bool? isVerified;
  String? verificationStatus;

  Company(
      {this.id, this.popularName, this.isVerified, this.verificationStatus});

  Company.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    popularName = json['popular_name'];
    isVerified = json['is_verified'];
    verificationStatus = json['verification_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['popular_name'] = popularName;
    data['is_verified'] = isVerified;
    data['verification_status'] = verificationStatus;
    return data;
  }
}

class Branch {
  String? id;
  String? name;
  AddressJson? addressJson;
  String? branchCode;

  Branch({this.id, this.name, this.addressJson, this.branchCode});

  Branch.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    addressJson = json['address_json'] != null
        ? AddressJson.fromJson(json['address_json'])
        : null;
    branchCode = json['branch_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    if (addressJson != null) {
      data['address_json'] = addressJson!.toJson();
    }
    data['branch_code'] = branchCode;
    return data;
  }
}

class AddressJson {
  String? zip;
  String? city;
  String? state;
  GeoCoordinate? geoCoordinate;

  AddressJson({this.zip, this.city, this.state, this.geoCoordinate});

  AddressJson.fromJson(Map<String, dynamic> json) {
    zip = json['zip'];
    city = json['city'];
    state = json['state'];
    geoCoordinate = json['geoCoordinate'] != null
        ? GeoCoordinate.fromJson(json['geoCoordinate'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['zip'] = zip;
    data['city'] = city;
    data['state'] = state;
    if (geoCoordinate != null) {
      data['geoCoordinate'] = geoCoordinate!.toJson();
    }
    return data;
  }
}

class GeoCoordinate {
  dynamic lat;
  dynamic lon;

  GeoCoordinate({this.lat, this.lon});

  GeoCoordinate.fromJson(Map<String, dynamic> json) {
    lat = json['lat'];
    lon = json['lon'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lat'] = lat;
    data['lon'] = lon;
    return data;
  }
}

class Department {
  String? id;
  String? displayName;

  Department({this.id, this.displayName});

  Department.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    displayName = json['display_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['display_name'] = displayName;
    return data;
  }
}

class User {
  String? id;
  String? name;
  String? email;
  String? gender;
  String? ppUrl;
  String? mobile;

  User({this.id, this.name, this.email, this.gender, this.ppUrl, this.mobile});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    gender = json['gender'];
    ppUrl = json['pp_url'];
    mobile = json['mobile'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['gender'] = gender;
    data['pp_url'] = ppUrl;
    data['mobile'] = mobile;
    return data;
  }
}

class TodaysAttendance {
  String? id;
  String? createdAt;
  String? updatedAt;
  bool? isActive;
  bool? isDeleted;
  String? employeeAttendanceConfig;
  String? employeeId;
  dynamic numberOfTimesPunched;
  bool? isOffDay;
  bool? isLeave;
  bool? isPartialLeave;
  String? todaysIncome;
  bool? isPresent;

  TodaysAttendance(
      {this.id,
        this.createdAt,
        this.updatedAt,
        this.isActive,
        this.isDeleted,
        this.employeeAttendanceConfig,
        this.employeeId,
        this.numberOfTimesPunched,
        this.isOffDay,
        this.isLeave,
        this.isPartialLeave,
        this.todaysIncome,
        this.isPresent});

  TodaysAttendance.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isActive = json['is_active'];
    isDeleted = json['is_deleted'];
    employeeAttendanceConfig = json['employee_attendance_config'];
    employeeId = json['employee_id'];
    numberOfTimesPunched = json['number_of_times_punched'];
    isOffDay = json['is_off_day'];
    isLeave = json['is_leave'];
    isPartialLeave = json['is_partial_leave'];
    todaysIncome = json['todays_income'];
    isPresent = json['is_present'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['is_active'] = isActive;
    data['is_deleted'] = isDeleted;
    data['employee_attendance_config'] = employeeAttendanceConfig;
    data['employee_id'] = employeeId;
    data['number_of_times_punched'] = numberOfTimesPunched;
    data['is_off_day'] = isOffDay;
    data['is_leave'] = isLeave;
    data['is_partial_leave'] = isPartialLeave;
    data['todays_income'] = todaysIncome;
    data['is_present'] = isPresent;
    return data;
  }
}

class Offboarding {
  String? lastWorkingDate;
  String? id;
  String? offBoardingStatus;

  Offboarding({this.lastWorkingDate, this.id, this.offBoardingStatus});

  Offboarding.fromJson(Map<String, dynamic> json) {
    lastWorkingDate = json['last_working_date'];
    id = json['id'];
    offBoardingStatus = json['off_boarding_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['last_working_date'] = lastWorkingDate;
    data['id'] = id;
    data['off_boarding_status'] = offBoardingStatus;
    return data;
  }
}

class ShiftData {
  String? name;
  String? effectiveFromDate;
  String? shiftCode;
  bool? isCurrent;
  String? id;

  ShiftData(
      {this.name,
        this.effectiveFromDate,
        this.shiftCode,
        this.isCurrent,
        this.id});

  ShiftData.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    effectiveFromDate = json['effective_from_date'];
    shiftCode = json['shift_code'];
    isCurrent = json['is_current'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['effective_from_date'] = effectiveFromDate;
    data['shift_code'] = shiftCode;
    data['is_current'] = isCurrent;
    data['id'] = id;
    return data;
  }
}
