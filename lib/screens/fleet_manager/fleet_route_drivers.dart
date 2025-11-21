import 'package:flutter/material.dart';

class FleetRouteDrivers extends StatelessWidget {
  final String routeId;
  const FleetRouteDrivers({Key? key, required this.routeId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Route Drivers')),
      body: Center(child: Text('Drivers for Route: $routeId')),
    );
  }
}