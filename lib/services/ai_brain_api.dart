import 'dart:convert';
import 'package:http/http.dart' as http;

class AIBrainAPI {
  static const String baseUrl = String.fromEnvironment(
    'AI_BRAIN_URL',
    defaultValue: 'http://127.0.0.1:8000',
  );

  static Future<bool> isConnected() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/health'))
          .timeout(const Duration(seconds: 10));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  static Future<String> sendMessage(String message) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl/chat'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'message': message}),
        )
        .timeout(const Duration(seconds: 60));

    if (response.statusCode != 200) {
      throw Exception('AI Brain error: ${response.statusCode}');
    }

    final data = jsonDecode(response.body);
    return data['response']?.toString() ?? 'No response received.';
  }
}
