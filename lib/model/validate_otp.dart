class OtpRequest {
  final String deviceId;
  final String firebaseId;
  final String idToken; // Firebase token
  final String loginSource;
  final String mobileNo;
  final String otp;
  final UserAcquisition userAcquisition;
  final String? receivedToken;

  OtpRequest({
    required this.deviceId,
    required this.firebaseId,
    required this.idToken, // Firebase token
    required this.loginSource,
    required this.mobileNo,
    required this.otp,
    required this.userAcquisition,
    this.receivedToken,
  });

  factory OtpRequest.fromJson(Map<String, dynamic> json) {
    var data = json['data'];
    String? receivedToken = data != null ? data['token'] : null;

    return OtpRequest(
      deviceId: json['device_id'] ?? '',
      firebaseId: json['firebaseId'] ?? '',
      idToken: json['idToken'] ?? '',
      loginSource: json['login_source'] ?? '',
      mobileNo: json['mobile_no'] ?? '',
      otp: json['otp'] ?? '',
      userAcquisition: data != null && data['user_acquisition'] != null
          ? UserAcquisition.fromJson(data['user_acquisition'])
          : UserAcquisition(
              appVersion: '',
              platform: '',
              utm: UTM(medium: '', source: '', src: '')),
      receivedToken: receivedToken,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'device_id': deviceId,
      'firebaseId': firebaseId,
      'idToken': idToken,
      'login_source': loginSource,
      'mobile_no': mobileNo,
      'otp': otp,
      'user_acquisition': userAcquisition.toJson(),
      'received_token': receivedToken,
    };
  }
}

class UserAcquisition {
  final String appVersion;
  final String platform;
  final UTM utm;

  UserAcquisition({
    required this.appVersion,
    required this.platform,
    required this.utm,
  });

  factory UserAcquisition.fromJson(Map<String, dynamic> json) {
    return UserAcquisition(
      appVersion: json['app_version'],
      platform: json['platform'],
      utm: UTM.fromJson(json['utm']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'app_version': appVersion,
      'platform': platform,
      'utm': utm.toJson(),
    };
  }
}

class UTM {
  final String medium;
  final String source;
  final String src;

  UTM({
    required this.medium,
    required this.source,
    required this.src,
  });

  factory UTM.fromJson(Map<String, dynamic> json) {
    return UTM(
      medium: json['medium'],
      source: json['source'],
      src: json['src'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'medium': medium,
      'source': source,
      'src': src,
    };
  }
}
