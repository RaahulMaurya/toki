import 'package:flutter/material.dart';

class TeacherProfilePage extends StatelessWidget {
  final dynamic teacherData;
  const TeacherProfilePage({Key? key, required this.teacherData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Teacher Profile')),
      body: Center(child: Text('Teacher Profile: ${teacherData?.toString() ?? 'Unknown'}')),
    );
  }
}