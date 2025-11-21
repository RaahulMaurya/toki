import 'package:flutter/material.dart';

class FleetDriverProfile extends StatelessWidget {
  final String driverId;
  const FleetDriverProfile({Key? key, required this.driverId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Driver Profile')),
      body: Center(child: Text('Driver Profile: $driverId')),
    );
  }
}