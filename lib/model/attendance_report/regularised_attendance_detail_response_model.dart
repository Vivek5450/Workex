class RegularisedAttendanceDetailResponseModel {
  int? code;
  String? message;
  List<Data>? data;
  Meta? meta;

  RegularisedAttendanceDetailResponseModel(
      {this.code, this.message, this.data, this.meta});

  RegularisedAttendanceDetailResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    return data;
  }
}

class Data {
  String? id;
  String? status;
  AttendanceLedger? attendanceLedger;
  String? description;
  Meta? meta;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
        this.status,
        this.attendanceLedger,
        this.description,
        this.meta,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    status = json['status'];
    attendanceLedger = json['attendance_ledger'] != null
        ? AttendanceLedger.fromJson(json['attendance_ledger'])
        : null;
    description = json['description'];
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['status'] = status;
    if (attendanceLedger != null) {
      data['attendance_ledger'] = attendanceLedger!.toJson();
    }
    data['description'] = description;
    if (meta != null) {
      data['meta'] = meta!.toJson();
    }
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class AttendanceLedger {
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
  bool? weeklyOffOverride;
  int? version;

  AttendanceLedger(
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
        this.restrictedLocation,
        this.regularisationRaised,
        this.weeklyOffOverride,
        this.version});

  AttendanceLedger.fromJson(Map<String, dynamic> json) {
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
    weeklyOffOverride = json['weekly_off_override'];
    version = json['version'];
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
    data['weekly_off_override'] = weeklyOffOverride;
    data['version'] = version;
    return data;
  }
}

class Meta {
  List<Details>? details;

  Meta({this.details});

  Meta.fromJson(Map<String, dynamic> json) {
    if (json['details'] != null) {
      details = <Details>[];
      json['details'].forEach((v) {
        details!.add(Details.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (details != null) {
      data['details'] = details!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Details {
  String? actionTime;

  Details({this.actionTime});

  Details.fromJson(Map<String, dynamic> json) {
    actionTime = json['action_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['action_time'] = actionTime;
    return data;
  }
}

class countInfo {
  int? count;

  countInfo({this.count});

  countInfo.fromJson(Map<String, dynamic> json) {
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['count'] = count;
    return data;
  }
}