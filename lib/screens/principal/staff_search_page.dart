import 'package:flutter/material.dart';

class StaffSearchPage extends StatelessWidget {
  const StaffSearchPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staff Search')),
      body: const Center(child: Text('Staff Search Page')),
    );
  }
}