import 'package:flutter/material.dart';

import '../models/task.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add · 67110643')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: TextField(
          decoration: const InputDecoration(labelText: 'Task title'),
          textInputAction: TextInputAction.done,
          onSubmitted: (text) {
            final title = text.trim();
            if (title.isEmpty) return;

            Navigator.pop<Task>(context, Task(title));
          },
        ),
      ),
    );
  }
}
