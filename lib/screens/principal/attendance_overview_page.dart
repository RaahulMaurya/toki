import 'package:flutter/material.dart';

class AttendanceOverviewPage extends StatelessWidget {
  const AttendanceOverviewPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Attendance Overview')),
      body: const Center(child: Text('Attendance Overview Page')),
    );
  }
}