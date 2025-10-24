import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  final String role;
  final String content;

  const MessageBubble({super.key, required this.role, required this.content});

  @override
  Widget build(BuildContext context) {
    final isUser = role == 'user';

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUser ? Colors.indigo[100] : Colors.grey[300],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(content),
      ),
    );
  }
}
