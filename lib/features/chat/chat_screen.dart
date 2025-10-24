import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'chat_controller.dart';
import '../widgets/input_bar.dart';
import '../widgets/message_bubble.dart';
import '../widgets/typing_indicator.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chat = context.watch<ChatController>();

    // Mostrar SnackBar si hay error
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (chat.error != null && chat.error!.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(chat.error!),
            backgroundColor: Colors.redAccent,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chatbot RAG'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => chat.clearHistory(),
            tooltip: 'Limpiar historial',
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: chat.messages.length,
                itemBuilder: (context, index) {
                  final msg = chat.messages[index];
                  return MessageBubble(
                    role: msg.role,
                    content: msg.content,
                  );
                },
              ),
            ),
            if (chat.loading) const TypingIndicator(),
            InputBar(
              onSend: (text) => chat.send(text),
              enabled: !chat.loading,
            ),
          ],
        ),
      ),
    );
  }
}
