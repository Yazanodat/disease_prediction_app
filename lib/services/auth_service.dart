import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static late SharedPreferences _prefs;

  static const _kName = 'auth_name';
  static const _kEmail = 'auth_email';
  static const _kPassword = 'auth_password';
  static const _kLoggedIn = 'auth_logged_in';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static bool get isLoggedIn => _prefs.getBool(_kLoggedIn) ?? false;
  static String get name => _prefs.getString(_kName) ?? '';
  static String get email => _prefs.getString(_kEmail) ?? '';

  static Future<String?> signup({
    required String fullName,
    required String email,
    required String password,
  }) async {
    if (fullName.trim().isEmpty || email.trim().isEmpty || password.trim().isEmpty) {
      return 'Please fill all fields';
    }
    await _prefs.setString(_kName, fullName.trim());
    await _prefs.setString(_kEmail, email.trim());
    await _prefs.setString(_kPassword, password);
    await _prefs.setBool(_kLoggedIn, true);
    return null;
  }

  static Future<String?> login({
    required String email,
    required String password,
  }) async {
    final savedEmail = _prefs.getString(_kEmail) ?? '';
    final savedPass = _prefs.getString(_kPassword) ?? '';

    if (savedEmail.isEmpty || savedPass.isEmpty) {
      return 'No account found. Please sign up first.';
    }
    if (savedEmail.trim() != email.trim() || savedPass != password) {
      return 'Invalid email or password';
    }
    await _prefs.setBool(_kLoggedIn, true);
    return null;
  }

  static Future<void> logout() async {
    await _prefs.setBool(_kLoggedIn, false);
  }

  static Future<String?> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    final savedPass = _prefs.getString(_kPassword) ?? '';
    if (currentPassword != savedPass) return 'Current password is incorrect';
    if (newPassword.trim().length < 6) return 'New password must be at least 6 characters';
    if (newPassword != confirmPassword) return 'Passwords do not match';
    await _prefs.setString(_kPassword, newPassword);
    return null;
  }
}
