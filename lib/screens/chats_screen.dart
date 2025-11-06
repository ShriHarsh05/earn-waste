import 'package:flutter/material.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chats'),
      ),
      body: Center(
        child: Text(
          'Chats Screen',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}