import 'package:flutter/material.dart';

class WeeklySchedulePage extends StatelessWidget {
  const WeeklySchedulePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weekly Schedule')),
      body: const Center(child: Text('Weekly Schedule Page')),
    );
  }
}