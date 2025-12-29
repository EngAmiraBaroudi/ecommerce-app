import 'package:shared_preferences/shared_preferences.dart';

class UserService {
  static const String _keyName = 'user_name';
  static const String _keyEmail = 'user_email';

  // حفظ بيانات المستخدم
  Future<void> saveUser(String name, String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyName, name);
    await prefs.setString(_keyEmail, email);
  }

  // تحميل بيانات المستخدم
  Future<Map<String, String>> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(_keyName) ?? '';
    final email = prefs.getString(_keyEmail) ?? '';
    return {'name': name, 'email': email};
  }

  // حذف بيانات المستخدم (عند Logout)
  Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyName);
    await prefs.remove(_keyEmail);
  }
}