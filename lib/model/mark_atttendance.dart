class AddressRequest {
  String city;
  String locality;
  GeoCoordinateRequest geoCoordinate;
  String state;
  String street;
  String zip;

  AddressRequest({
    required this.city,
    required this.locality,
    required this.geoCoordinate,
    required this.state,
    required this.street,
    required this.zip,
  });

  factory AddressRequest.fromJson(Map<String, dynamic> json) {
    return AddressRequest(
      zip: json['zip'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      street: json['street'] ?? '',
      locality: json['locality'] ?? '',
      geoCoordinate: GeoCoordinateRequest.fromJson(json['geoCoordinate'] ?? {}),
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
    };
  }
}

class GeoCoordinateRequest {
  double lat;
  double lon;

  GeoCoordinateRequest({
    required this.lat,
    required this.lon,
  });

  factory GeoCoordinateRequest.fromJson(Map<String, dynamic> json) {
    return GeoCoordinateRequest(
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
  AddressRequest address;
  double lat;
  double lon;
  String? photoUrl;

  AttendanceRequestBody({
    required this.address,
    required this.lat,
    required this.lon,
    required this.photoUrl
  });

  Map<String, dynamic> toJson() {
    return {
      'address': address.toJson(),
      'lat': lat,
      'lon': lon,
      'photo_url' : photoUrl,
    };
  }
}
