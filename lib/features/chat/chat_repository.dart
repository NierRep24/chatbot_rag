import 'package:chatbot_rag/core/api_client.dart';
import 'package:chatbot_rag/core/models.dart';

class ChatRepository {
  final ApiClient apiClient = ApiClient();

  Future<String> ask(String message, List<Message> history) async {
    try {
      final historyList = history
          .map((m) => {"role": m.role, "content": m.content})
          .toList();

      final response = await apiClient.postChat({
        "message": message,
        "history": historyList,
      });

      if (response.statusCode == 200) {
        return response.data['answer'] ?? 'Sin respuesta del servidor.';
      } else {
        return 'Error ${response.statusCode}: ${response.statusMessage}';
      }
    } catch (e) {
      return 'Error al conectar con el servidor: $e';
    }
  }
}
