import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  static const String _tempUserToken = "tempUserToken";
  static const String _token = "token";
  static const String _refreshToken = "refreshToken";

  static const String _smeUserToken = "smeUserToken";
  static const String _smeRefreshToken = "smeRefreshToken";

  static setTempUserToken(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tempUserToken, value);
  }

  Future<String> getTempUserToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tempUserToken) ?? '';
  }

  static setToken(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_token, value);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_token);
  }

  static setRefreshToken(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_refreshToken, value);
  }

  static Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_refreshToken) ?? '';
  }

  static setSmeUserToken(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_smeUserToken, value);
  }

  Future<String?> getSmeUserToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_smeUserToken) ?? '';
  }

  static setSmeRefreshToken(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_smeRefreshToken, value);
  }

  static Future<String?> getSmeRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_smeRefreshToken) ?? '';
  }

  String getHRMSInternalToken() =>
      'RGEOigYE7ucwWdHnK5SaHK9QC6uvAK3r9JLR5J0BKoumEFQOam7mZg9CBzYvFA2sAgkMU1txeeMxfsZz02X84wHtRWH1PUoFyFak5iYzLWmiidxQW86WBWWZd2Y1tZKE';
}
