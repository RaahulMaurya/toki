import 'package:flutter/material.dart';

class FleetTickets extends StatelessWidget {
  const FleetTickets({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tickets')),
      body: const Center(child: Text('Fleet Tickets Page')),
    );
  }
}