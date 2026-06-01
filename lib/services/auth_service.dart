import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _keyLoggedIn = 'isLoggedIn';
  static const _keyName = 'userName';
  static const _keyUsername = 'userUsername';
  static const _keyEmail = 'userEmail';
  static const _keyPassword = 'userPassword';
  static const _keyPhone = 'userPhone';
  static const _keyBirthday = 'userBirthday';
  static const _keyGender = 'userGender';

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyLoggedIn) ?? false;
  }

  static Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty) return false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyName, name);
    await prefs.setString(_keyEmail, email);
    await prefs.setString(_keyPassword, password);
    await prefs.setString(_keyUsername, name.toLowerCase().replaceAll(' ', '_'));
    await prefs.setBool(_keyLoggedIn, true);
    return true;
  }

  static Future<bool> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString(_keyEmail) ?? '';
    final savedPassword = prefs.getString(_keyPassword) ?? '';
    if (savedEmail == email && savedPassword == password) {
      await prefs.setBool(_keyLoggedIn, true);
      return true;
    }
    return false;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLoggedIn, false);
  }

  static Future<Map<String, String>> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'name': prefs.getString(_keyName) ?? '',
      'username': prefs.getString(_keyUsername) ?? '',
      'email': prefs.getString(_keyEmail) ?? '',
      'phone': prefs.getString(_keyPhone) ?? '',
      'birthday': prefs.getString(_keyBirthday) ?? '',
      'gender': prefs.getString(_keyGender) ?? '',
    };
  }

  static Future<void> updateProfile({
    required String name,
    required String username,
    required String phone,
    required String birthday,
    required String gender,
    String? newPassword,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyName, name);
    await prefs.setString(_keyUsername, username);
    await prefs.setString(_keyPhone, phone);
    await prefs.setString(_keyBirthday, birthday);
    await prefs.setString(_keyGender, gender);
    if (newPassword != null && newPassword.isNotEmpty) {
      await prefs.setString(_keyPassword, newPassword);
    }
  }
}
