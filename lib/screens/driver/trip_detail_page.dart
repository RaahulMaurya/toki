import 'package:flutter/material.dart';

class TripDetailPage extends StatelessWidget {
  final String tripId;
  const TripDetailPage({Key? key, required this.tripId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trip Details')),
      body: Center(child: Text('Trip Details for: $tripId')),
    );
  }
}