class SendOtpRequest {
  final String mobileNo;
  final String firebaseToken;
  final String role;

  SendOtpRequest({
    required this.mobileNo,
    required this.firebaseToken,
    this.role = 'EMPLOYEE',
  });

  Map<String, dynamic> toJson() {
    return {
      'mobile_no': mobileNo,
      'idToken': firebaseToken,
      'role': role,
    };
  }
}
