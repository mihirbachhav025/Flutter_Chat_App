import 'package:flutter/material.dart';

class EmptyChat extends StatelessWidget {
  const EmptyChat({
    Key key,
    this.message = 'Start the conversation by sending a message.',
  }) : super(key: key);

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.chat_bubble_outline,
            size: 64,
          ),
          const SizedBox(height: 12),
          const Text(
            'No messages yet',
            style: TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 4),
          Text(message),
        ],
      ),
    );
  }
}