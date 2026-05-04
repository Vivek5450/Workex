class MyShiftDetailResponseModel {
  int? code;
  String? message;
  List<Data>? data;
  Meta? meta;

  MyShiftDetailResponseModel({this.code, this.message, this.data, this.meta});

  MyShiftDetailResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    return data;
  }
}

class Data {
  String? employeeId;
  Shift? shift;
  List<String>? applicableWeekDays;
  bool? isCurrentShift;
  String? effectiveFromDate;

  Data({
    this.employeeId,
    this.shift,
    this.applicableWeekDays,
    this.isCurrentShift,
    this.effectiveFromDate,
  });

  Data.fromJson(Map<String, dynamic> json) {
    employeeId = json['employee_id'];
    shift = json['shift'] != null ? Shift.fromJson(json['shift']) : null;
    applicableWeekDays = json['applicable_week_days'] != null
        ? List<String>.from(json['applicable_week_days'])
        : null;
    isCurrentShift = json['is_current_shift'];
    effectiveFromDate = json['effective_from_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employee_id'] = employeeId;
    if (shift != null) data['shift'] = shift!.toJson();
    if (applicableWeekDays != null) {
      data['applicable_week_days'] = applicableWeekDays;
    }
    data['is_current_shift'] = isCurrentShift;
    data['effective_from_date'] = effectiveFromDate;
    return data;
  }
}


class Shift {
  String? id;
  String? name;
  String? startTime;
  String? endTime;
  String? shiftCode;
  int? totalShiftDuration;

  Shift(
      {this.id,
        this.name,
        this.startTime,
        this.endTime,
        this.shiftCode,
        this.totalShiftDuration});

  Shift.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    shiftCode = json['shift_code'];
    totalShiftDuration = json['total_shift_duration'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['start_time'] = this.startTime;
    data['end_time'] = this.endTime;
    data['shift_code'] = this.shiftCode;
    data['total_shift_duration'] = this.totalShiftDuration;
    return data;
  }
}

class Meta {
  int? count;

  Meta({this.count});

  Meta.fromJson(Map<String, dynamic> json) {
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    return data;
  }
}