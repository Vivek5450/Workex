import 'package:shared_preferences/shared_preferences.dart';

class PreferenceService {
  static PreferenceService? _preferences;

  static const String _idToken = 'IDTOKEN';
  static const String _validateIDToken = "auth_token";
  static const String _hrKey = "access_token";
  static const String _accessKey = "access_token_key";
  static const String _profileKey = "profile_url_key";
  static const String _attendanceLedgerID = "attendance_ledger";
  static const String _accountID = "marketplace_token";
  static const String _firebaseIDToken = "firebase_id_token";
  static const String _token = "token";

  static Future<SharedPreferences> sharedPreferences =
  SharedPreferences.getInstance();

  Future<void> init() async {
    _preferences =
    (await SharedPreferences.getInstance()) as PreferenceService?;
  }

  //firebase token
  static saveFirebaseToken(String firebaseToken) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_idToken, firebaseToken);
  }

  Future<String> getFirebaseToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_idToken) ?? '';
  }

  Future<void> clearFirebaseTokenData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_idToken);
  }

//validate otp token
  Future<void> saveOTPToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_validateIDToken, token);
  }

  Future<String> getOTPToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_validateIDToken) ?? '';
  }

  Future<void> clearOTPToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_validateIDToken);
  }

  //hr access token
  Future<void> saveHrAccessToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_hrKey, token);
  }

  Future<String> getHrAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_hrKey) ?? '';
  }

  Future<void> clearHrAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_hrKey);
  }

  // access token
  Future<void> saveAccessToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_accessKey, token);
  }

  Future<String> getAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_accessKey) ?? '';
  }

//profile Pic

  Future<void> saveprofilePic(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, token);
  }

  Future<String> getprofilePic() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_profileKey) ?? '';
  }

  Future<void> clearAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_accessKey);
  }

  //save emp Id
  Future<void> saveAttendanceLedgerID(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_attendanceLedgerID, token);
  }

  Future<String> getAttendanceLedgerID() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_attendanceLedgerID) ?? '';
  }

  Future<void> clearAttendanceLedgerID() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_attendanceLedgerID);
  }

  //AppBar BottomSheet Calling id

//save emp Id
  Future<void> saveAccountID(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_accountID, token);
  }

  Future<String> getAccountID() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_accountID) ?? '';
  }

  Future<void> clearAccountID() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_accountID);
  }

  // Send OTP
  Future<void> setFirebaseIDToken(String? firebaseIDToken) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_firebaseIDToken, firebaseIDToken ?? '');
  }

  Future<String> getFirebaseIDToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_firebaseIDToken) ?? '';
  }

  Future<void> setToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_token, token ?? '');
  }

  Future<String> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_token) ?? '';
  }

}
