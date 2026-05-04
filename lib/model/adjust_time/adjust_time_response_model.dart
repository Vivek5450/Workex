class AdjustClockInTimeResponseModel {
  int? code;
  String? message;
  Data? data;

  AdjustClockInTimeResponseModel({this.code, this.message, this.data});

  AdjustClockInTimeResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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
    data['id'] = this.id;
    data['status'] = this.status;
    if (this.attendanceLedger != null) {
      data['attendance_ledger'] = this.attendanceLedger!.toJson();
    }
    data['description'] = this.description;
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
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
  String? lastUpdatedRole;
  bool? restrictedLocation;
  bool? regularisationRaised;
  bool? weeklyOffOverride;
  int? version;
  int? workingHoursCompleted;
  int? earlyExitDuration;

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
        this.lastUpdatedRole,
        this.restrictedLocation,
        this.regularisationRaised,
        this.weeklyOffOverride,
        this.version,
        this.workingHoursCompleted,
        this.earlyExitDuration});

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
    lastUpdatedRole = json['last_updated_role'];
    restrictedLocation = json['restricted_location'];
    regularisationRaised = json['regularisation_raised'];
    weeklyOffOverride = json['weekly_off_override'];
    version = json['version'];
    workingHoursCompleted = json['working_hours_completed'];
    earlyExitDuration = json['early_exit_duration'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['date'] = this.date;
    data['number_of_times_punched'] = this.numberOfTimesPunched;
    data['is_leave'] = this.isLeave;
    data['is_partial_leave'] = this.isPartialLeave;
    data['is_off_day'] = this.isOffDay;
    data['is_present'] = this.isPresent;
    data['employee_attendance_config_id'] = this.employeeAttendanceConfigId;
    data['configured_in_time'] = this.configuredInTime;
    data['configured_out_time'] = this.configuredOutTime;
    data['employee_id'] = this.employeeId;
    data['is_verified'] = this.isVerified;
    data['last_updated_role'] = this.lastUpdatedRole;
    data['restricted_location'] = this.restrictedLocation;
    data['regularisation_raised'] = this.regularisationRaised;
    data['weekly_off_override'] = this.weeklyOffOverride;
    data['version'] = this.version;
    data['working_hours_completed'] = this.workingHoursCompleted;
    data['early_exit_duration'] = this.earlyExitDuration;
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
    if (this.details != null) {
      data['details'] = this.details!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Details {
  String? actionTime;
  String? ledgerLogId;

  Details({this.actionTime, this.ledgerLogId});

  Details.fromJson(Map<String, dynamic> json) {
    actionTime = json['action_time'];
    ledgerLogId = json['ledger_log_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['action_time'] = this.actionTime;
    data['ledger_log_id'] = this.ledgerLogId;
    return data;
  }
}