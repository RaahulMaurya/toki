import 'package:flutter/material.dart';

class StudentProfilePage extends StatelessWidget {
  final dynamic studentData;
  const StudentProfilePage({Key? key, required this.studentData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      body: Center(child: Text('Student Profile: ${studentData?.toString() ?? 'Unknown'}')),
    );
  }
}