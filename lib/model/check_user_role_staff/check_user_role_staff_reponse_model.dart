class CheckUserRoleStaffResponseModel {
  int? code;
  String? message;
  Data? data;

  CheckUserRoleStaffResponseModel({this.code, this.message, this.data});

  CheckUserRoleStaffResponseModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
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
  bool? skip;
  List<Roles>? roles;

  Data({this.skip, this.roles});

  Data.fromJson(Map<String, dynamic> json) {
    skip = json['skip'];
    if (json['roles'] != null) {
      roles = <Roles>[];
      json['roles'].forEach((v) {
        roles!.add(new Roles.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['skip'] = this.skip;
    if (this.roles != null) {
      data['roles'] = this.roles!.map((v) => v.toJson()).toList();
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
    json['company'] != null ? new Company.fromJson(json['company']) : null;
    role = json['role'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['user_id'] = this.userId;
    if (this.company != null) {
      data['company'] = this.company!.toJson();
    }
    data['role'] = this.role;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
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
    json['address'] != null ? new Address.fromJson(json['address']) : null;
    companyType = json['company_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['popular_name'] = this.popularName;
    if (this.address != null) {
      data['address'] = this.address!.toJson();
    }
    data['company_type'] = this.companyType;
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
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    designation = json['designation'] != null
        ? new Designation.fromJson(json['designation'])
        : null;
    reportingTo = json['reporting_to'] != null
        ? new ReportingTo.fromJson(json['reporting_to'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['joining_date'] = this.joiningDate;
    data['status'] = this.status;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    if (this.reportingTo != null) {
      data['reporting_to'] = this.reportingTo!.toJson();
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
    data['name'] = this.name;
    data['id'] = this.id;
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
    data['display_name'] = this.displayName;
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
    data['name'] = this.name;
    return data;
  }
}