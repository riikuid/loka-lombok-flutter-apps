import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:loka_lombok/core/result.dart';
import 'package:loka_lombok/features/chat/models/chat_response.dart';

class ChatRepository {
  http.Client? _activeClient;

  Future<Result<ChatResponse>> send(String query) async {
    _activeClient = http.Client();
    try {
      final baseUrl = dotenv.env['BASE_URL'] ?? '';
      final response = await _activeClient!.post(
        Uri.parse('$baseUrl/chatbot'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'query': query}),
      );
      if (response.statusCode == 200) {
        return Result.success(
          ChatResponse.fromJson(
            jsonDecode(response.body) as Map<String, dynamic>,
          ),
        );
      }
      return Result.failed('HTTP ${response.statusCode}');
    } on http.ClientException catch (e) {
      if (e.message.toLowerCase().contains('closed')) {
        return const Result.cancelled();
      }
      return Result.failed(e.message);
    } catch (e) {
      return Result.failed(e.toString());
    } finally {
      _activeClient = null;
    }
  }

  void cancel() {
    _activeClient?.close();
    _activeClient = null;
  }
}
