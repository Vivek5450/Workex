class BasicDetailsData {
  final bool skip;
  final LatestSession? latestSession;

  BasicDetailsData({
    required this.skip,
    this.latestSession,
  });

  factory BasicDetailsData.fromJson(Map<String, dynamic> json) {
    return BasicDetailsData(
      skip: json['skip'],
      latestSession: json['latest_session'] != null
          ? LatestSession.fromJson(json['latest_session'])
          : null,
    );
  }
}

class LatestSession {
  final String id;
  final Role role;
  final String marketplaceRole;

  LatestSession({
    required this.id,
    required this.role,
    required this.marketplaceRole,
  });

  factory LatestSession.fromJson(Map<String, dynamic> json) {
    return LatestSession(
      id: json['id'],
      role: Role.fromJson(json['role']),
      marketplaceRole: json['marketplace_role'],
    );
  }
}

class Role {
  final String id;
  final User user;
  final Company company;
  final String role;

  Role({
    required this.id,
    required this.user,
    required this.company,
    required this.role,
  });

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      id: json['id'],
      user: User.fromJson(json['user']),
      company: Company.fromJson(json['company']),
      role: json['role'],
    );
  }
}

class User {
  final String name;
  final String id;

  User({
    required this.name,
    required this.id,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      id: json['id'],
    );
  }
}

class Company {
  final String id;
  final String popularName;

  Company({
    required this.id,
    required this.popularName,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'],
      popularName: json['popular_name'],
    );
  }
}
