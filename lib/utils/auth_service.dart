import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _token = "auth_token";
  static const String _userId = "userId";
  static const String _clubId = "clubId";
  static const String _categoryId = "categoryId";

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_token, token);
  }

  static Future<void> saveUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userId, userId);
  }

  static Future<void> saveClubId(String clubId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_clubId, clubId);
  }

  static Future<void> saveCategoryId(String categoryId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_categoryId, categoryId);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_token);
  }

  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userId);
  }

  static Future<String?> getClubId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_clubId);
  }

  static Future<String?> getCategoryId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_categoryId);
  }

  static Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_token);
  }

  static Future<void> removeUserId() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userId);
  }

  static Future<void> removeClubId() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_clubId);
  }

  static Future<void> removeCategoryId() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_categoryId);
  }
}
