import '../attendance_report/attendance_report_response_model.dart';

class AttendanceShiftResponseModel {
  int? code;
  String? message;
  Data? data;
  Meta? meta;

    AttendanceShiftResponseModel({
    this.code,
    this.message,
    this.data,
    this.meta,
  });

  AttendanceShiftResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    return data;
  }
}

class Data {
  String? id;
  String? date;
  int? numberOfTimesPunched;
  bool? isLeave;
  bool? isPartialLeave;
  bool? isOffDay;
  bool? isPresent;
  String? employeeAttendanceConfigId;
  String? configuredInTime;
  String? configuredOutTime;
  String? employeeId;
  bool? isVerified;
  bool? restrictedLocation;
  bool? regularisationRaised;
  bool? regularisationAttendance;
  bool? weeklyOffOverride;
  int? version;
  List<AttendanceLedgerDetail>? attendanceLedgerDetail;


  Data({
    this.id,
    this.date,
    this.numberOfTimesPunched,
    this.isLeave,
    this.isPartialLeave,
    this.isOffDay,
    this.isPresent,
    this.employeeAttendanceConfigId,
    this.configuredInTime,
    this.configuredOutTime,
    this.employeeId,
    this.isVerified,
    this.restrictedLocation,
    this.regularisationRaised,
    this.regularisationAttendance,
    this.weeklyOffOverride,
    this.version,
    this.attendanceLedgerDetail
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['date'];
    numberOfTimesPunched = json['number_of_times_punched'];
    isLeave = json['is_leave'];
    isPartialLeave = json['is_partial_leave'];
    isOffDay = json['is_off_day'];
    isPresent = json['is_present'];
    employeeAttendanceConfigId = json['employee_attendance_config_id'];
    configuredInTime = json['configured_in_time'];
    configuredOutTime = json['configured_out_time'];
    employeeId = json['employee_id'];
    isVerified = json['is_verified'];
    restrictedLocation = json['restricted_location'];
    regularisationRaised = json['regularisation_raised'];
    regularisationAttendance = json['regularized_attendance'];
    weeklyOffOverride = json['weekly_off_override'];
    version = json['version'];
    if (json['attendance_ledger_detail'] != null) {
      attendanceLedgerDetail = <AttendanceLedgerDetail>[];
      json['attendance_ledger_detail'].forEach((v) {
        attendanceLedgerDetail!.add(new AttendanceLedgerDetail.fromJson(v));
      });
    }

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['date'] = date;
    data['number_of_times_punched'] = numberOfTimesPunched;
    data['is_leave'] = isLeave;
    data['is_partial_leave'] = isPartialLeave;
    data['is_off_day'] = isOffDay;
    data['is_present'] = isPresent;
    data['employee_attendance_config_id'] = employeeAttendanceConfigId;
    data['configured_in_time'] = configuredInTime;
    data['configured_out_time'] = configuredOutTime;
    data['employee_id'] = employeeId;
    data['is_verified'] = isVerified;
    data['restricted_location'] = restrictedLocation;
    data['regularisation_raised'] = regularisationRaised;
    data['regularized_attendance'] = regularisationAttendance;
    data['weekly_off_override'] = weeklyOffOverride;
    data['version'] = version;
    if (this.attendanceLedgerDetail != null) {
      data['attendance_ledger_detail'] =
          this.attendanceLedgerDetail!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  bool isRegularisationApproved() {
    return regularisationAttendance != null && regularisationAttendance! ;
  }
}

class Meta {
  bool? allowClockIn;
  String? message;
  String? shiftCode;

  Meta({this.allowClockIn, this.message, this.shiftCode});

  Meta.fromJson(Map<String, dynamic> json) {
    allowClockIn = json['allow_clock_in'];
    message = json['message'];
    shiftCode = json['shift_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['allow_clock_in'] = allowClockIn;
    data['message'] = message;
    data['shift_code'] = shiftCode;
    return data;
  }
}
class AttendanceLedgerDetail {
  String? id;
  double? lat;
  double? lon;
  String? photoUrl;
  String? attendanceLedgerId;
  String? actionTime;
  Address? address;
  double? distanceMeters;
  bool? isVerified;
  bool? isRejected;
  FaceUrls? faceUrls;
  int? isFaceVerified;
  int? isRestrictedLocationVerified;
  Meta? meta;
  bool? showButton;
  String? verificationStatus;
  String? filledThrough;
  String? type;

  AttendanceLedgerDetail(
      {this.id,
        this.lat,
        this.lon,
        this.photoUrl,
        this.attendanceLedgerId,
        this.actionTime,
        this.address,
        this.distanceMeters,
        this.isVerified,
        this.isRejected,
        this.faceUrls,
        this.isFaceVerified,
        this.isRestrictedLocationVerified,
        this.meta,
        this.showButton,
        this.verificationStatus,
        this.filledThrough,
        this.type});

  AttendanceLedgerDetail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    lat = json['lat'];
    lon = json['lon'];
    photoUrl = json['photo_url'];
    attendanceLedgerId = json['attendance_ledger_id'];
    actionTime = json['action_time'];
    address =
    json['address'] != null ? new Address.fromJson(json['address']) : null;
    distanceMeters = json['distance_meters'];
    isVerified = json['is_verified'];
    isRejected = json['is_rejected'];
    faceUrls = json['face_urls'] != null
        ? new FaceUrls.fromJson(json['face_urls'])
        : null;
    isFaceVerified = json['is_face_verified'];
    isRestrictedLocationVerified = json['is_restricted_location_verified'];
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
    showButton = json['show_button'];
    verificationStatus = json['verification_status'];
    filledThrough = json['filled_through'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['lat'] = this.lat;
    data['lon'] = this.lon;
    data['photo_url'] = this.photoUrl;
    data['attendance_ledger_id'] = this.attendanceLedgerId;
    data['action_time'] = this.actionTime;
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    data['distance_meters'] = this.distanceMeters;
    data['is_verified'] = this.isVerified;
    data['is_rejected'] = this.isRejected;
    if (this.faceUrls != null) {
      data['face_urls'] = this.faceUrls!.toJson();
    }
    data['is_face_verified'] = this.isFaceVerified;
    data['is_restricted_location_verified'] = this.isRestrictedLocationVerified;
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    data['show_button'] = this.showButton;
    data['verification_status'] = this.verificationStatus;
    data['filled_through'] = this.filledThrough;
    data['type'] = this.type;
    return data;
  }
}