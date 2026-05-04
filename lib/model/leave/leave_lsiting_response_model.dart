class LeaveListingResponseModel {
  dynamic code;
  String? message;
  List<Data>? data;
  Meta? meta;

  LeaveListingResponseModel({this.code, this.message, this.data, this.meta});

  LeaveListingResponseModel.fromJson(Map<String, dynamic> json) {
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
  String? fromDate;
  String? endDate;
  String? leaveShift;
  Employee? employee;
  dynamic numberOfLeaveDays;
  String? description;
  LeaveConfig? leaveConfig;
  String? createdAt;
  String? approvalStatus;

  Data(
      {this.id,
        this.fromDate,
        this.endDate,
        this.leaveShift,
        this.employee,
        this.numberOfLeaveDays,
        this.description,
        this.leaveConfig,
        this.createdAt,
        this.approvalStatus});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fromDate = json['from_date'];
    endDate = json['end_date'];
    leaveShift = json['leave_shift'];
    employee = json['employee'] != null
        ? Employee.fromJson(json['employee'])
        : null;
    numberOfLeaveDays = json['number_of_leave_days'];
    description = json['description'];
    leaveConfig = json['leave_config'] != null
        ? LeaveConfig.fromJson(json['leave_config'])
        : null;
    createdAt = json['created_at'];
    approvalStatus = json['approval_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['from_date'] = fromDate;
    data['end_date'] = endDate;
    data['leave_shift'] = leaveShift;
    if (employee != null) {
      data['employee'] = employee!.toJson();
    }
    data['number_of_leave_days'] = numberOfLeaveDays;
    data['description'] = description;
    if (leaveConfig != null) {
      data['leave_config'] = leaveConfig!.toJson();
    }
    data['created_at'] = createdAt;
    data['approval_status'] = approvalStatus;
    return data;
  }
}

class Employee {
  String? id;
  String? name;
  Branch? branch;
  Department? department;
  Designation? designation;

  Employee(
      {this.id, this.name, this.branch, this.department, this.designation});

  Employee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    branch =
    json['branch'] != null ? Branch.fromJson(json['branch']) : null;
    department = json['department'] != null
        ? Department.fromJson(json['department'])
        : null;
    designation = json['designation'] != null
        ? Designation.fromJson(json['designation'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    if (branch != null) {
      data['branch'] = branch!.toJson();
    }
    if (department != null) {
      data['department'] = department!.toJson();
    }
    if (designation != null) {
      data['designation'] = designation!.toJson();
    }
    return data;
  }
}

class Branch {
  String? id;
  String? name;
  AddressJson? addressJson;
  String? branchCode;

  Branch({this.id, this.name, this.addressJson, this.branchCode});

  Branch.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    addressJson = json['address_json'] != null
        ? AddressJson.fromJson(json['address_json'])
        : null;
    branchCode = json['branch_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    if (addressJson != null) {
      data['address_json'] = addressJson!.toJson();
    }
    data['branch_code'] = branchCode;
    return data;
  }
}

class AddressJson {
  String? zip;
  String? city;
  String? state;
  GeoCoordinate? geoCoordinate;

  AddressJson({this.zip, this.city, this.state, this.geoCoordinate});

  AddressJson.fromJson(Map<String, dynamic> json) {
    zip = json['zip'];
    city = json['city'];
    state = json['state'];
    geoCoordinate = json['geoCoordinate'] != null
        ? GeoCoordinate.fromJson(json['geoCoordinate'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['zip'] = zip;
    data['city'] = city;
    data['state'] = state;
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

class Department {
  String? id;
  String? displayName;

  Department({this.id, this.displayName});

  Department.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    displayName = json['display_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['display_name'] = displayName;
    return data;
  }
}

class Designation {
  String? id;
  String? name;

  Designation({this.id, this.name});

  Designation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}

class LeaveConfig {
  String? id;
  String? name;
  String? employeeLeaveType;

  LeaveConfig({this.id, this.name, this.employeeLeaveType});

  LeaveConfig.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    employeeLeaveType = json['employee_leave_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['employee_leave_type'] = employeeLeaveType;
    return data;
  }
}

class Meta {
  dynamic totalCount;

  Meta({this.totalCount});

  Meta.fromJson(Map<String, dynamic> json) {
    totalCount = json['total_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_count'] = totalCount;
    return data;
  }
}