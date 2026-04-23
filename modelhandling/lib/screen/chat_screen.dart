import 'package:flutter/material.dart';
import 'package:modelhandling/controller/chat_controller%20(4).dart';
import '../controller/chat_controller.dart';

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _chatScreenState extends State<ChatScreen> {
  final controller = ChatController();
  final messageController = TextEditingController();
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    controller.loadMessages();
    controller.listenToMessages();
  }

  @override
  void dispose() {
    controller.dispose();
    messageController.dispose();
    scrollController.dispose();

    super.dispose();
  }

  void sendMessage() {
    if (messageController.text.trim().isEmpty) return;

    final text = messageController.text.trim();

    controller.sendMessage("User", text);

    messageController.clear();

    Future.delayed(Duration(milliseconds: 100), () {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }
}
