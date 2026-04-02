import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class ChatService {
  ChatService._();

  static String get _baseUrl => AuthService.baseUrl;

  /// Sends a message to backend and returns the assistant reply text.
  static Future<String> sendMessage({
    required String message,
  }) async {
    final uri = Uri.parse('$_baseUrl/chatbot/message');

    // Optional: include token if available (recommended)
    final headers = <String, String>{
      'Content-Type': 'application/json',
      if (AuthService.token != null && AuthService.token!.isNotEmpty)
        'Authorization': 'Bearer ${AuthService.token}',
    };

    final res = await http.post(
      uri,
      headers: headers,
      body: jsonEncode({
        'message': message,
        // ✅ no need to send userId if backend uses token
      }),
    );

    final data = _safeJson(res.body);

    if (res.statusCode >= 200 && res.statusCode < 300) {
      // expecting: { data: { reply: "..." } }
      final reply = (data['data']?['reply'] ?? data['reply'] ?? '').toString();
      if (reply.trim().isEmpty) {
        throw Exception('Empty reply from server');
      }
      return reply;
    }

    final msg = (data['message'] ?? 'Chat failed').toString();
    throw Exception(msg);
  }

  static Map<String, dynamic> _safeJson(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) {
        return decoded.map((k, v) => MapEntry(k.toString(), v));
      }
    } catch (_) {}
    return <String, dynamic>{};
  }
}