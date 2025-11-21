import 'package:flutter/material.dart';

class ClassAttendanceDetailPage extends StatelessWidget {
  final dynamic classData;
  const ClassAttendanceDetailPage({Key? key, required this.classData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Class Attendance')),
      body: Center(child: Text('Class Attendance for: ${classData?.toString() ?? 'Unknown'}')),
    );
  }
}