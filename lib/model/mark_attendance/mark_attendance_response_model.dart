class MarkAttendanceResponseModel {
  int? code;
  String? message;
  String? errorType;
  AttendanceData? data;

  MarkAttendanceResponseModel({
    this.code,
    this.message,
    this.errorType,
    this.data,
  });

  MarkAttendanceResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    errorType = json['error_type'];
    data = json['data'] != null ? AttendanceData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {};
    map['code'] = code;
    map['message'] = message;
    map['error_type'] = errorType;
    if (data != null) {
      map['data'] = data!.toJson();
    }
    return map;
  }
}
class AttendanceData {
  String? id;
  double? lat;
  double? lon;
  String? attendanceLedgerId;
  String? actionTime;
  Address? address;
  double? distanceMeters;
  bool? isVerified;
  bool? isRejected;
  int? isFaceVerified;
  int? isRestrictedLocationVerified;
  AttendanceMeta? meta;
  bool? showButton;
  String? verificationStatus;
  String? filledThrough;
  String? type;

  AttendanceData({
    this.id,
    this.lat,
    this.lon,
    this.attendanceLedgerId,
    this.actionTime,
    this.address,
    this.distanceMeters,
    this.isVerified,
    this.isRejected,
    this.isFaceVerified,
    this.isRestrictedLocationVerified,
    this.meta,
    this.showButton,
    this.verificationStatus,
    this.filledThrough,
    this.type,
  });

  AttendanceData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    lat = (json['lat'] as num?)?.toDouble();
    lon = (json['lon'] as num?)?.toDouble();
    attendanceLedgerId = json['attendance_ledger_id'];
    actionTime = json['action_time'];
    address = json['address'] != null ? Address.fromJson(json['address']) : null;
    distanceMeters = (json['distance_meters'] as num?)?.toDouble();
    isVerified = json['is_verified'];
    isRejected = json['is_rejected'];
    isFaceVerified = json['is_face_verified'];
    isRestrictedLocationVerified = json['is_restricted_location_verified'];
    meta = json['meta'] != null ? AttendanceMeta.fromJson(json['meta']) : null;
    showButton = json['show_button'];
    verificationStatus = json['verification_status'];
    filledThrough = json['filled_through'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['lat'] = lat;
    data['lon'] = lon;
    data['attendance_ledger_id'] = attendanceLedgerId;
    data['action_time'] = actionTime;
    data['address'] = address?.toJson();
    data['distance_meters'] = distanceMeters;
    data['is_verified'] = isVerified;
    data['is_rejected'] = isRejected;
    data['is_face_verified'] = isFaceVerified;
    data['is_restricted_location_verified'] = isRestrictedLocationVerified;
    data['meta'] = meta?.toJson();
    data['show_button'] = showButton;
    data['verification_status'] = verificationStatus;
    data['filled_through'] = filledThrough;
    data['type'] = type;
    return data;
  }
}
class Address {
  String? city;
  String? locality;
  GeoCoordinate? geoCoordinate;
  String? state;
  String? street;
  String? zip;

  Address({
    this.city,
    this.locality,
    this.geoCoordinate,
    this.state,
    this.street,
    this.zip,
  });

  Address.fromJson(Map<String, dynamic> json) {
    city = json['city'];
    locality = json['locality'];
    geoCoordinate = json['geoCoordinate'] != null
        ? GeoCoordinate.fromJson(json['geoCoordinate'])
        : null;
    state = json['state'];
    street = json['street'];
    zip = json['zip'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['city'] = city;
    data['locality'] = locality;
    data['geoCoordinate'] = geoCoordinate?.toJson();
    data['state'] = state;
    data['street'] = street;
    data['zip'] = zip;
    return data;
  }
}

class GeoCoordinate {
  double? lat;
  double? lon;

  GeoCoordinate({this.lat, this.lon});

  GeoCoordinate.fromJson(Map<String, dynamic> json) {
    lat = (json['lat'] as num?)?.toDouble();
    lon = (json['lon'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lon': lon,
    };
  }
}

class AttendanceMeta {
  List<String>? messages;
  List<String>? errorMessages;

  AttendanceMeta({this.messages, this.errorMessages});

  AttendanceMeta.fromJson(Map<String, dynamic> json) {
    messages = (json['messages'] as List?)?.map((e) => e.toString()).toList();
    errorMessages =
        (json['error_messages'] as List?)?.map((e) => e.toString()).toList();
  }

  Map<String, dynamic> toJson() {
    return {
      'messages': messages,
      'error_messages': errorMessages,
    };
  }
}


