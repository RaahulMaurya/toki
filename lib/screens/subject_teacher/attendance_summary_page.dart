import 'package:flutter/material.dart';

class AttendanceSummaryPage extends StatelessWidget {
  const AttendanceSummaryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Attendance Summary')),
      body: const Center(child: Text('Attendance Summary Page')),
    );
  }
}