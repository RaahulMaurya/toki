import 'package:flutter/material.dart';

class FleetSearchRoutes extends StatelessWidget {
  const FleetSearchRoutes({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Routes')),
      body: const Center(child: Text('Search Routes Page')),
    );
  }
}