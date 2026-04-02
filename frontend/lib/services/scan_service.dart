import 'dart:convert';
import 'package:http/http.dart' as http;

import '../services/auth_service.dart';

class ScanService {
  ScanService._();

  /// ✅ Save scan result to backend
  /// Backend expects POST /scan/save
  static Future<void> saveScan({
    required String disease,
    required double confidence,
    required String type,
    required String severity,
  }) async {
    final token = AuthService.token;
    final userId = AuthService.userId;

    if (token == null || token.isEmpty) throw Exception("Not logged in");
    if (userId == null || userId.isEmpty) throw Exception("User ID missing");

    final uri = Uri.parse('${AuthService.baseUrl}/scan/save');

    final res = await http.post(
      uri,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'userId': userId,
        'disease': disease,
        'confidence': confidence,
        'type': type,
        'severity': severity,
      }),
    );

    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception(_safeMsg(res.body, fallback: 'Failed to save scan'));
    }
  }

  /// ✅ Get scan history (Backend expects /scan/history/:userId)
  static Future<List<Map<String, dynamic>>> getMyHistory({int limit = 200}) async {
    final token = AuthService.token;
    final userId = AuthService.userId;

    if (token == null || token.isEmpty) throw Exception("Not logged in");
    if (userId == null || userId.isEmpty) throw Exception("User ID missing");

    final uri = Uri.parse('${AuthService.baseUrl}/scan/history/$userId?limit=$limit');

    final res = await http.get(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception(_safeMsg(res.body, fallback: 'Failed to load history'));
    }

    final decoded = jsonDecode(res.body);
    final list = (decoded is Map && decoded['data'] is List) ? decoded['data'] as List : <dynamic>[];

    return list
        .map((e) => (e as Map).map((k, v) => MapEntry(k.toString(), v)))
        .toList();
  }

  static String _safeMsg(String body, {required String fallback}) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map && decoded['message'] != null) return decoded['message'].toString();
    } catch (_) {}
    return fallback;
  }
}