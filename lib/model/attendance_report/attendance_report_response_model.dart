class AttendanceReportResponseModel {
  int? code;
  String? message;
  List<Data>? data;

  AttendanceReportResponseModel({this.code, this.message, this.data});

  AttendanceReportResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? lastUpdatedRole;
  bool? restrictedLocation;
  bool? regularisationRaised;
  bool? regularizedAttendance;
  bool? weeklyOffOverride;
  int? version;
  List<AttendanceLedgerDetail>? attendanceLedgerDetail;
  int? effectiveHoursInSeconds;
  int? workingHoursCompleted;
  int? earlyExitDuration;
  LeaveLedger? leaveLedger;

  Data(
      {this.id,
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
        this.lastUpdatedRole,
        this.restrictedLocation,
        this.regularisationRaised,
        this.regularizedAttendance,
        this.weeklyOffOverride,
        this.version,
        this.attendanceLedgerDetail,
        this.effectiveHoursInSeconds,
        this.workingHoursCompleted,
        this.earlyExitDuration,
        this.leaveLedger});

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
    lastUpdatedRole = json['last_updated_role'];
    restrictedLocation = json['restricted_location'];
    regularisationRaised = json['regularisation_raised'];
    regularizedAttendance = json['regularized_attendance'];
    weeklyOffOverride = json['weekly_off_override'];
    version = json['version'];
    if (json['attendance_ledger_detail'] != null) {
      attendanceLedgerDetail = <AttendanceLedgerDetail>[];
      json['attendance_ledger_detail'].forEach((v) {
        attendanceLedgerDetail!.add(AttendanceLedgerDetail.fromJson(v));
      });
    }
    effectiveHoursInSeconds = json['effective_hours_in_seconds'];
    workingHoursCompleted = json['working_hours_completed'];
    earlyExitDuration = json['early_exit_duration'];
    leaveLedger = json['leave_ledger'] != null
        ? LeaveLedger.fromJson(json['leave_ledger'])
        : null;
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
    data['last_updated_role'] = lastUpdatedRole;
    data['restricted_location'] = restrictedLocation;
    data['regularisation_raised'] = regularisationRaised;
    data['weekly_off_override'] = weeklyOffOverride;
    data['version'] = version;
    if (attendanceLedgerDetail != null) {
      data['attendance_ledger_detail'] =
          attendanceLedgerDetail!.map((v) => v.toJson()).toList();
    }
    data['effective_hours_in_seconds'] = effectiveHoursInSeconds;
    data['working_hours_completed'] = workingHoursCompleted;
    data['early_exit_duration'] = earlyExitDuration;
    if (leaveLedger != null) {
      data['leave_ledger'] = leaveLedger!.toJson();
    }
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
  int? earlyExitDuration;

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
        this.type,
        this.earlyExitDuration});

  AttendanceLedgerDetail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    lat = json['lat'];
    lon = json['lon'];
    photoUrl = json['photo_url'];
    attendanceLedgerId = json['attendance_ledger_id'];
    actionTime = json['action_time'];
    address =
    json['address'] != null ? Address.fromJson(json['address']) : null;
    distanceMeters = json['distance_meters'];
    isVerified = json['is_verified'];
    isRejected = json['is_rejected'];
    faceUrls = json['face_urls'] != null
        ? FaceUrls.fromJson(json['face_urls'])
        : null;
    isFaceVerified = json['is_face_verified'];
    isRestrictedLocationVerified = json['is_restricted_location_verified'];
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    showButton = json['show_button'];
    verificationStatus = json['verification_status'];
    filledThrough = json['filled_through'];
    type = json['type'];
    earlyExitDuration = json['early_exit_duration'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['lat'] = lat;
    data['lon'] = lon;
    data['photo_url'] = photoUrl;
    data['attendance_ledger_id'] = attendanceLedgerId;
    data['action_time'] = actionTime;
    if (address != null) {
      data['address'] = address!.toJson();
    }
    data['distance_meters'] = distanceMeters;
    data['is_verified'] = isVerified;
    data['is_rejected'] = isRejected;
    if (faceUrls != null) {
      data['face_urls'] = faceUrls!.toJson();
    }
    data['is_face_verified'] = isFaceVerified;
    data['is_restricted_location_verified'] = isRestrictedLocationVerified;
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    data['show_button'] = showButton;
    data['verification_status'] = verificationStatus;
    data['filled_through'] = filledThrough;
    data['type'] = type;
    data['early_exit_duration'] = earlyExitDuration;
    return data;
  }
}

class Address {
  String? zip;
  String? city;
  String? state;
  String? street;
  String? locality;
  GeoCoordinate? geoCoordinate;

  Address(
      {this.zip,
        this.city,
        this.state,
        this.street,
        this.locality,
        this.geoCoordinate});

  Address.fromJson(Map<String, dynamic> json) {
    zip = json['zip'];
    city = json['city'];
    state = json['state'];
    street = json['street'];
    locality = json['locality'];
    geoCoordinate = json['geoCoordinate'] != null
        ? GeoCoordinate.fromJson(json['geoCoordinate'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['zip'] = zip;
    data['city'] = city;
    data['state'] = state;
    data['street'] = street;
    data['locality'] = locality;
    if (geoCoordinate != null) {
      data['geoCoordinate'] = geoCoordinate!.toJson();
    }
    return data;
  }
}

class GeoCoordinate {
  double? lat;
  double? lon;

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

class FaceUrls {
  List<String>? faceUrls;
  String? resizedImageUrl;
  String? thumbnailImageUrl;

  FaceUrls({this.faceUrls, this.resizedImageUrl, this.thumbnailImageUrl});

  FaceUrls.fromJson(Map<String, dynamic> json) {
    faceUrls = json['face_urls'].cast<String>();
    resizedImageUrl = json['resized_image_url'];
    thumbnailImageUrl = json['thumbnail_image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['face_urls'] = faceUrls;
    data['resized_image_url'] = resizedImageUrl;
    data['thumbnail_image_url'] = thumbnailImageUrl;
    return data;
  }
}

class Meta {
  List<dynamic>? messages; // Since we don't know the type, use dynamic
  List<String>? errorMessages;

  Meta({this.messages, this.errorMessages});

  Meta.fromJson(Map<String, dynamic> json) {
    messages = json['messages'];
    errorMessages = json['error_messages']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['messages'] = messages;
    data['error_messages'] = errorMessages;
    return data;
  }
}

class LeaveLedger {
  String? id;
  String? employeeLeaveType;
  String? leaveShift;

  LeaveLedger({this.id, this.employeeLeaveType, this.leaveShift});

  LeaveLedger.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeLeaveType = json['employee_leave_type'];
    leaveShift = json['leave_shift'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['employee_leave_type'] = employeeLeaveType;
    data['leave_shift'] = leaveShift;
    return data;
  }
}