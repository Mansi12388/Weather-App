import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _loginKey = "isLoggedIn";
  static const String _emailKey = "userEmail";

  /// Save login status
  static Future<void> saveLogin(String email) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setBool(_loginKey, true);
    await prefs.setString(_emailKey, email);
  }

  /// Check if user is logged in
  static Future<bool> isLoggedIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.getBool(_loginKey) ?? false;
  }

  /// Get logged in user's email
  static Future<String> getEmail() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.getString(_emailKey) ?? "";
  }

  /// Logout user
  static Future<void> logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setBool(_loginKey, false);
    await prefs.remove(_emailKey);
  }
}
