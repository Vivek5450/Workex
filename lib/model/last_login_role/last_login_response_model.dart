class LastLoginResponseModel {
  int? code;
  String? message;
  Data? data;

  LastLoginResponseModel({this.code, this.message, this.data});

  LastLoginResponseModel.fromJson(Map<String, dynamic> json) {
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
  LatestSession? latestSession;

  Data({this.skip, this.latestSession});

  Data.fromJson(Map<String, dynamic> json) {
    skip = json['skip'];
    latestSession = json['latest_session'] != null
        ? LatestSession.fromJson(json['latest_session'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['skip'] = skip;
    if (latestSession != null) {
      data['latest_session'] = latestSession!.toJson();
    }
    return data;
  }

  String getUserRole() {
    if (latestSession?.role != null && (latestSession?.role?.role?.isNotEmpty ?? false)) {
      return latestSession!.role!.role!;
    } else if (latestSession?.marketplaceRole?.isNotEmpty ?? false) {
      return latestSession!.marketplaceRole!;
    } else {
      return "";
    }
  }


}

class LatestSession {
  String? id;
  Role? role;
  String? marketplaceRole;

  LatestSession({this.id, this.role, this.marketplaceRole});

  LatestSession.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    role = json['role'] != null ? Role.fromJson(json['role']) : null;
    marketplaceRole = json['marketplace_role'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    if (role != null) {
      data['role'] = role!.toJson();
    }
    data['marketplace_role'] = marketplaceRole;
    return data;
  }



}

class Role {
  String? id;
  User? user;
  Company? company;
  String? role;

  Role({this.id, this.user, this.company, this.role});

  Role.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    company =
    json['company'] != null ? Company.fromJson(json['company']) : null;
    role = json['role'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (company != null) {
      data['company'] = company!.toJson();
    }
    data['role'] = role;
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

class Company {
  String? id;
  String? popularName;

  Company({this.id, this.popularName});

  Company.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    popularName = json['popular_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['popular_name'] = popularName;
    return data;
  }
}