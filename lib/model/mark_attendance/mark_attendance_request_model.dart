class MarkAttendanceRequestModel {
  String city;
  String locality;
  GeoCoordinate geoCoordinate;
  String state;
  String street;
  String zip;
  String photoUrl;

  MarkAttendanceRequestModel({
    required this.city,
    required this.locality,
    required this.geoCoordinate,
    required this.state,
    required this.street,
    required this.zip,
    required this.photoUrl
  });

  factory MarkAttendanceRequestModel.fromJson(Map<String, dynamic> json) {
    return MarkAttendanceRequestModel(
      zip: json['zip'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      street: json['street'] ?? '',
      locality: json['locality'] ?? '',
      geoCoordinate: GeoCoordinate.fromJson(json['geoCoordinate'] ?? {}),
      photoUrl: json['photo_url'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'city': city,
      'locality': locality,
      'geoCoordinate': geoCoordinate.toJson(),
      'state': state,
      'street': street,
      'zip': zip,
      'photo_url': photoUrl,
    };
  }
}

class GeoCoordinate {
  double lat;
  double lon;

  GeoCoordinate({
    required this.lat,
    required this.lon,
  });

  factory GeoCoordinate.fromJson(Map<String, dynamic> json) {
    return GeoCoordinate(
      lat: (json['lat'] ?? 0.0).toDouble(),
      lon: (json['lon'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'lon': lon,
    };
  }
}

class AttendanceRequestBody {
  MarkAttendanceRequestModel address;
  double lat;
  double lon;

  AttendanceRequestBody({
    required this.address,
    required this.lat,
    required this.lon,
  });

  Map<String, dynamic> toJson() {
    return {
      'address': address.toJson(),
      'lat': lat,
      'lon': lon,
    };
  }
}
