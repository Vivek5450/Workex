class SwitchUserResponseModel {
  int? code;
  String? message;
  Data? data;

  SwitchUserResponseModel({this.code, this.message, this.data});

  SwitchUserResponseModel.fromJson(Map<String, dynamic> json) {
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
  MagnetoTokens? magnetoTokens;
  HrTokens? hrTokens;

  Data({this.magnetoTokens, this.hrTokens});

  Data.fromJson(Map<String, dynamic> json) {
    magnetoTokens = json['magneto_tokens'] != null
        ? MagnetoTokens.fromJson(json['magneto_tokens'])
        : null;
    hrTokens = json['hr_tokens'] != null
        ? HrTokens.fromJson(json['hr_tokens'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (magnetoTokens != null) {
      data['magneto_tokens'] = magnetoTokens!.toJson();
    }
    if (hrTokens != null) {
      data['hr_tokens'] = hrTokens!.toJson();
    }
    return data;
  }
}

class MagnetoTokens {
  User? user;
  String? accessToken;
  String? refreshToken;

  MagnetoTokens({this.user, this.accessToken, this.refreshToken});

  MagnetoTokens.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['access_token'] = accessToken;
    data['refresh_token'] = refreshToken;
    return data;
  }
}

class User {
  String? userId;
  String? name;
  String? profilePicUrl;
  bool? isNew;
  String? email;
  int? onboardingState;
  bool? isOnboardingCompleted;

  User(
      {this.userId,
        this.name,
        this.profilePicUrl,
        this.isNew,
        this.email,
        this.onboardingState,
        this.isOnboardingCompleted});

  User.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    name = json['name'];
    profilePicUrl = json['profile_pic_url'];
    isNew = json['is_new'];
    email = json['email'];
    onboardingState = json['onboarding_state'];
    isOnboardingCompleted = json['is_onboarding_completed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['name'] = name;
    data['profile_pic_url'] = profilePicUrl;
    data['is_new'] = isNew;
    data['email'] = email;
    data['onboarding_state'] = onboardingState;
    data['is_onboarding_completed'] = isOnboardingCompleted;
    return data;
  }
}

class HrTokens {
  String? accessToken;
  String? refreshToken;
  String? roleId;

  HrTokens({this.accessToken, this.refreshToken, this.roleId});

  HrTokens.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    roleId = json['role_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['access_token'] = accessToken;
    data['refresh_token'] = refreshToken;
    data['role_id'] = roleId;
    return data;
  }
}