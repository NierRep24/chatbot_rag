import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:chatbot_rag/core/models.dart';
import 'package:chatbot_rag/features/chat/chat_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChatController extends ChangeNotifier {
  final ChatRepository _repo = ChatRepository();
  final List<Message> _messages = [];
  bool _loading = false;
  String? _error;

  List<Message> get messages => _messages;
  bool get loading => _loading;
  String? get error => _error;

  ChatController() {
    _loadHistory();
  }

  Future<void> send(String text) async {
    if (text.trim().isEmpty) return;

    _messages.add(Message(role: 'user', content: text));
    _loading = true;
    _error = null;
    notifyListeners();

    final answer = await _repo.ask(text, _messages);

    if (answer.isEmpty ||
        answer.startsWith('Error') ||
        answer == 'Sin respuesta del servidor.') {
      _error = answer;
    } else {
      _messages.add(Message(role: 'assistant', content: answer));
      await _saveHistory();
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> _saveHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final data =
        _messages.map((m) => {'role': m.role, 'content': m.content}).toList();
    prefs.setString('chat_history', jsonEncode(data));
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('chat_history');
    if (jsonString != null) {
      final List<dynamic> data = jsonDecode(jsonString);
      _messages.clear();
      _messages.addAll(data
          .map((m) => Message(role: m['role'], content: m['content']))
          .toList());
      notifyListeners();
    }
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('chat_history');
    _messages.clear();
    notifyListeners();
  }
}
