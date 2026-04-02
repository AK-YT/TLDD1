// class AuthService {
//   static bool _isLoggedIn = false;

//   static bool get isLoggedIn => _isLoggedIn;

//   static void login() {
//     _isLoggedIn = true;
//   }

//   static void logout() {
//     _isLoggedIn = false;
//   }
// }











// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';

// class AuthService {
//   AuthService._();

//   static const String _tokenKey = 'auth_token';
//   static const String _userIdKey = 'auth_user_id';
//   static const String _userNameKey = 'auth_user_name';
//   static const String _userEmailKey = 'auth_user_email';

//   /// ✅ IMPORTANT: set correct base url
//   /// - Android Emulator: http://10.0.2.2:4000
//   /// - iOS Simulator: http://127.0.0.1:4000
//   /// - Real phone: http://YOUR_PC_IP:4000
//   // static const String baseUrl = 'http://192.168.1.7:4000';

//   static const String baseUrl = 'http://10.96.123.75:4000';

//   static String? _token;
//   static String? _userId;
//   static String? _userName;
//   static String? _userEmail;

//   static bool get isLoggedIn => (_token != null && _token!.isNotEmpty);
//   static String? get token => _token;
//   static String? get userId => _userId;
//   static String? get userName => _userName;
//   static String? get userEmail => _userEmail;

//   /// Call this once in app start if you want auto-login:
//   static Future<void> init() async {
//     final prefs = await SharedPreferences.getInstance();
//     _token = prefs.getString(_tokenKey);
//     _userId = prefs.getString(_userIdKey);
//     _userName = prefs.getString(_userNameKey);
//     _userEmail = prefs.getString(_userEmailKey);
//   }

//   static Future<void> logout() async {
//     _token = null;
//     _userId = null;
//     _userName = null;
//     _userEmail = null;

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove(_tokenKey);
//     await prefs.remove(_userIdKey);
//     await prefs.remove(_userNameKey);
//     await prefs.remove(_userEmailKey);
//   }

//   /// ✅ REGISTER
//   static Future<void> register({
//     required String name,
//     required String email,
//     required String password,
//   }) async {
//     final uri = Uri.parse('$baseUrl/auth/register');

//     final res = await http.post(
//       uri,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({
//         'name': name.trim(),
//         'email': email.trim(),
//         'password': password,
//       }),
//     );

//     final data = _safeJson(res.body);

//     if (res.statusCode >= 200 && res.statusCode < 300) {
//       return;
//     }

//     final msg = (data['message'] ?? 'Registration failed').toString();
//     throw Exception(msg);
//   }

//   /// ✅ LOGIN (saves token + user)
//   static Future<void> login({
//     required String email,
//     required String password,
//   }) async {
//     final uri = Uri.parse('$baseUrl/auth/login');

//     final res = await http.post(
//       uri,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({
//         'email': email.trim(),
//         'password': password,
//       }),
//     );

//     final data = _safeJson(res.body);

//     if (res.statusCode >= 200 && res.statusCode < 300) {
//       final token = (data['token'] ?? '').toString();
//       final user = (data['user'] is Map) ? (data['user'] as Map) : <dynamic, dynamic>{};

//       final id = (user['id'] ?? user['_id'] ?? '').toString();
//       final name = (user['name'] ?? '').toString();
//       final userEmail = (user['email'] ?? '').toString();

//       if (token.isEmpty || id.isEmpty) {
//         throw Exception('Login response missing token/user id');
//       }

//       _token = token;
//       _userId = id;
//       _userName = name;
//       _userEmail = userEmail;

//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString(_tokenKey, token);
//       await prefs.setString(_userIdKey, id);
//       await prefs.setString(_userNameKey, name);
//       await prefs.setString(_userEmailKey, userEmail);

//       return;
//     }

//     final msg = (data['message'] ?? 'Invalid credentials').toString();
//     throw Exception(msg);
//   }

//   static Map<String, dynamic> _safeJson(String body) {
//     try {
//       final decoded = jsonDecode(body);
//       if (decoded is Map<String, dynamic>) return decoded;
//       if (decoded is Map) return decoded.map((k, v) => MapEntry(k.toString(), v));
//     } catch (_) {}
//     return <String, dynamic>{};
//   }
// }













import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  AuthService._();

  static const String _tokenKey = 'auth_token';
  static const String _userIdKey = 'auth_user_id';
  static const String _userNameKey = 'auth_user_name';
  static const String _userEmailKey = 'auth_user_email';

  // ✅ Your PC IP (works on real phone when backend is listening on 0.0.0.0)
  // static const String baseUrl = 'http://10.96.123.75:4000';
  // static const String baseUrl = 'http://192.168.1.118:4000';
  // static const String baseUrl = 'http://10.132.110.75:4000';
  static const String baseUrl = 'http://172.20.10.2:4000';



  static String? _token;
  static String? _userId;
  static String? _userName;
  static String? _userEmail;

  static bool get isLoggedIn => (_token != null && _token!.isNotEmpty);
  static String? get token => _token;
  static String? get userId => _userId;
  static String? get userName => _userName;
  static String? get userEmail => _userEmail;

  /// Call once at app start for auto-login
  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(_tokenKey);
    _userId = prefs.getString(_userIdKey);
    _userName = prefs.getString(_userNameKey);
    _userEmail = prefs.getString(_userEmailKey);
  }

  static Future<void> logout() async {
    _token = null;
    _userId = null;
    _userName = null;
    _userEmail = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userIdKey);
    await prefs.remove(_userNameKey);
    await prefs.remove(_userEmailKey);
  }

  /// ✅ REGISTER
  static Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse('$baseUrl/auth/register');

    final res = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name.trim(),
        'email': email.trim(),
        'password': password,
      }),
    );

    final data = _safeJson(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) return;

    final msg = (data['message'] ?? 'Registration failed').toString();
    throw Exception(msg);
  }

  /// ✅ LOGIN (saves token + user)
  static Future<void> login({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse('$baseUrl/auth/login');

    final res = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email.trim(),
        'password': password,
      }),
    );

    final data = _safeJson(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) {
      final token = (data['token'] ?? '').toString();
      final user = (data['user'] is Map) ? (data['user'] as Map) : <dynamic, dynamic>{};

      final id = (user['id'] ?? user['_id'] ?? '').toString();
      final name = (user['name'] ?? '').toString();
      final userEmail = (user['email'] ?? '').toString();

      if (token.isEmpty || id.isEmpty) {
        throw Exception('Login response missing token/user id');
      }

      _token = token;
      _userId = id;
      _userName = name;
      _userEmail = userEmail;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, token);
      await prefs.setString(_userIdKey, id);
      await prefs.setString(_userNameKey, name);
      await prefs.setString(_userEmailKey, userEmail);

      return;
    }

    final msg = (data['message'] ?? 'Invalid credentials').toString();
    throw Exception(msg);
  }

  /// ✅ UPDATE PROFILE (name + email)  -> PUT /auth/profile
  static Future<void> updateProfile({
    required String name,
    required String email,
  }) async {
    if (_token == null || _token!.isEmpty) {
      throw Exception("Not logged in");
    }

    final uri = Uri.parse('$baseUrl/auth/profile');

    final res = await http.put(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_token',
      },
      body: jsonEncode({
        'name': name.trim(),
        'email': email.trim(),
      }),
    );

    final data = _safeJson(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) {
      final user = (data['user'] is Map) ? (data['user'] as Map) : <dynamic, dynamic>{};

      final id = (user['id'] ?? user['_id'] ?? _userId ?? '').toString();
      final newName = (user['name'] ?? name).toString();
      final newEmail = (user['email'] ?? email).toString();

      _userId = id.isNotEmpty ? id : _userId;
      _userName = newName;
      _userEmail = newEmail;

      final prefs = await SharedPreferences.getInstance();
      if (_token != null) await prefs.setString(_tokenKey, _token!);
      if (_userId != null) await prefs.setString(_userIdKey, _userId!);
      await prefs.setString(_userNameKey, _userName ?? '');
      await prefs.setString(_userEmailKey, _userEmail ?? '');

      return;
    }

    final msg = (data['message'] ?? 'Update failed').toString();
    throw Exception(msg);
  }

  /// ✅ CHANGE PASSWORD -> PUT /auth/password
  static Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    if (_token == null || _token!.isEmpty) {
      throw Exception("Not logged in");
    }

    final uri = Uri.parse('$baseUrl/auth/password');

    final res = await http.put(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_token',
      },
      body: jsonEncode({
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      }),
    );

    final data = _safeJson(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) return;

    final msg = (data['message'] ?? 'Password update failed').toString();
    throw Exception(msg);
  }

  static Map<String, dynamic> _safeJson(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return decoded.map((k, v) => MapEntry(k.toString(), v));
    } catch (_) {}
    return <String, dynamic>{};
  }
}