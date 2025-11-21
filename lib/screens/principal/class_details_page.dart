import 'package:flutter/material.dart';

class ClassDetailsPage extends StatelessWidget {
  final dynamic classData;
  const ClassDetailsPage({Key? key, required this.classData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Class Details')),
      body: Center(child: Text('Class Details for: ${classData?.toString() ?? 'Unknown'}')),
    );
  }
}