import 'package:flutter/material.dart';

class MoreOptionsPrincipal extends StatelessWidget {
  const MoreOptionsPrincipal({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('More Options')),
      body: const Center(child: Text('Principal More Options Page')),
    );
  }
}