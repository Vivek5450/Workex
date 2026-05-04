class MarketPalaceCompanyDetailsResponseModel {
  int? code;
  String? message;
  Data? data;

  MarketPalaceCompanyDetailsResponseModel({this.code, this.message, this.data});

  MarketPalaceCompanyDetailsResponseModel.fromJson(Map<String, dynamic> json) {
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
  bool? skip;
  List<Roles>? roles;

  Data({this.skip, this.roles});

  Data.fromJson(Map<String, dynamic> json) {
    skip = json['skip'];
    if (json['roles'] != null) {
      roles = <Roles>[];
      json['roles'].forEach((v) {
        roles!.add(Roles.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['skip'] = skip;
    if (roles != null) {
      data['roles'] = roles!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Roles {
  String? id;
  String? userId;
  Company? company;
  String? role;
  Employee? employee;

  Roles({this.id, this.userId, this.company, this.role, this.employee});

  Roles.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    company =
    json['company'] != null ? Company.fromJson(json['company']) : null;
    role = json['role'];
    employee = json['employee'] != null
        ? Employee.fromJson(json['employee'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    if (company != null) {
      data['company'] = company!.toJson();
    }
    data['role'] = role;
    if (employee != null) {
      data['employee'] = employee!.toJson();
    }
    return data;
  }
}

class Company {
  String? id;
  String? popularName;
  Address? address;
  String? companyType;

  Company({this.id, this.popularName, this.address, this.companyType});

  Company.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    popularName = json['popular_name'];
    address =
    json['address'] != null ? Address.fromJson(json['address']) : null;
    companyType = json['company_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['popular_name'] = popularName;
    if (address != null) {
      data['address'] = address!.toJson();
    }
    data['company_type'] = companyType;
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

class Employee {
  String? id;
  String? joiningDate;
  String? status;
  User? user;
  Designation? designation;
  ReportingTo? reportingTo;

  Employee(
      {this.id,
        this.joiningDate,
        this.status,
        this.user,
        this.designation,
        this.reportingTo});

  Employee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    joiningDate = json['joining_date'];
    status = json['status'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    designation = json['designation'] != null
        ? Designation.fromJson(json['designation'])
        : null;
    reportingTo = json['reporting_to'] != null
        ? ReportingTo.fromJson(json['reporting_to'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['joining_date'] = joiningDate;
    data['status'] = status;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (designation != null) {
      data['designation'] = designation!.toJson();
    }
    if (reportingTo != null) {
      data['reporting_to'] = reportingTo!.toJson();
    }
    return data;
  }
}

class User {
  String? name;
  String? id;

  User({this.name, this.id});

  User.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['id'] = id;
    return data;
  }
}

class Designation {
  String? displayName;

  Designation({this.displayName});

  Designation.fromJson(Map<String, dynamic> json) {
    displayName = json['display_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['display_name'] = displayName;
    return data;
  }
}

class ReportingTo {
  String? name;

  ReportingTo({this.name});

  ReportingTo.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    return data;
  }
}