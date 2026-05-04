class GeoFencingResponseModel {
  int? code;
  String? message;
  List<Data>? data;
  Meta? meta;

  GeoFencingResponseModel({this.code, this.message, this.data, this.meta});

  GeoFencingResponseModel.fromJson(Map<String, dynamic> json) {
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

    final Map<String, dynamic> data = <String, dynamic>{};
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
  String? id;
  RestrictedLocation? restrictedLocation;

  Data({this.id, this.restrictedLocation});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    restrictedLocation = json['restricted_location'] != null
        ? new RestrictedLocation.fromJson(json['restricted_location'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    if (this.restrictedLocation != null) {
      data['restricted_location'] = this.restrictedLocation!.toJson();
    }
    return data;
  }
}

class RestrictedLocation {
  Address? address;
  double? latitude;
  double? longitude;
  String? id;
  dynamic attendanceRadius;
  String? branchId;
  String? name;
  bool? isActive;
  String? formattedAddress;

  RestrictedLocation(
      {this.address,
        this.latitude,
        this.longitude,
        this.id,
        this.attendanceRadius,
        this.branchId,
        this.name,
        this.isActive,
        this.formattedAddress});

  RestrictedLocation.fromJson(Map<String, dynamic> json) {
    address =
    json['address'] != null ? new Address.fromJson(json['address']) : null;
    latitude = json['latitude'];
    longitude = json['longitude'];
    id = json['id'];
    attendanceRadius = json['attendance_radius'];
    branchId = json['branch_id'];
    name = json['name'];
    isActive = json['is_active'];
    formattedAddress = json['formatted_address'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['id'] = this.id;
    data['attendance_radius'] = this.attendanceRadius;
    data['branch_id'] = this.branchId;
    data['name'] = this.name;
    data['is_active'] = this.isActive;
    data['formatted_address'] = this.formattedAddress;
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
        ? new GeoCoordinate.fromJson(json['geoCoordinate'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['zip'] = this.zip;
    data['city'] = this.city;
    data['state'] = this.state;
    data['street'] = this.street;
    data['locality'] = this.locality;
    if (this.geoCoordinate != null) {
      data['geoCoordinate'] = this.geoCoordinate!.toJson();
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
    data['lat'] = this.lat;
    data['lon'] = this.lon;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['count'] = this.count;
    return data;
  }
}