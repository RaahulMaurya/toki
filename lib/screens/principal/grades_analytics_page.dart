import 'package:flutter/material.dart';

class GradesAnalyticsPage extends StatelessWidget {
  const GradesAnalyticsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grades Analytics')),
      body: const Center(child: Text('Grades Analytics Page')),
    );
  }
}