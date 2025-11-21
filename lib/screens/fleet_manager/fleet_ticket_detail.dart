import 'package:flutter/material.dart';

class FleetTicketDetail extends StatelessWidget {
  final String ticketId;
  const FleetTicketDetail({Key? key, required this.ticketId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ticket Details')),
      body: Center(child: Text('Ticket Details for: $ticketId')),
    );
  }
}