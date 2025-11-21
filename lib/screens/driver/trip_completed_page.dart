import 'package:flutter/material.dart';

class TripCompletedPage extends StatelessWidget {
  final String tripId;
  const TripCompletedPage({Key? key, required this.tripId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trip Completed')),
      body: Center(child: Text('Trip Completed: $tripId')),
    );
  }
}