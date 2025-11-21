import 'package:flutter/material.dart';

class TaskDetailsPage extends StatelessWidget {
  final dynamic taskData;
  const TaskDetailsPage({Key? key, required this.taskData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task Details')),
      body: Center(child: Text('Task Details for: ${taskData?.toString() ?? 'Unknown'}')),
    );
  }
}