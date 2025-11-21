import 'package:flutter/material.dart';

class FleetMoreOptions extends StatelessWidget {
  const FleetMoreOptions({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('More Options')),
      body: const Center(child: Text('Fleet More Options Page')),
    );
  }
}