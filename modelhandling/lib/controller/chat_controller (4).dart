import 'package:supabase_flutter/supabase_flutter.dart';

class ChatController {
  final supabase = Supabase.instance.client;

  Future<void> sendMessage(String username, String message) async {
    final newMessage = {
      'username': username,
      'message': message,
    };

    await supabase.from('messages').insert(newMessage);
  }

  void loadMessages() {
    // Implement based on your stream or fetch logic
  }

  void listenToMessages() {
    // Implement Supabase realtime subscription here
  }

  void dispose() {
    // Clean up streams if needed
  }
}
