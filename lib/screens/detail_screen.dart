import 'package:flutter/material.dart';

import '../models/task.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.task});

  final Task task;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late final AppLifecycleListener _app;

  @override
  void initState() {
    super.initState();
    _app = AppLifecycleListener(onPause: () => debugPrint('App: paused'));
    debugPrint('Detail: initState');
  }

  @override
  void dispose() {
    _app.dispose();
    debugPrint('Detail: dispose');
    super.dispose();
  }

  void _done() => Navigator.pop<bool>(context, true);

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Flexible(child: Text(task.title, overflow: TextOverflow.ellipsis)),
            const Text(' · 67110643'),
          ],
        ),
      ),
      body: Center(
        child: FilledButton(onPressed: _done, child: const Text('Mark done')),
      ),
    );
  }
}
