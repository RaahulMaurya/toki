import 'package:flutter/material.dart';

class HomePrincipal extends StatelessWidget {
  const HomePrincipal({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Principal Home'),
      ),
      body: const Center(
        child: Text('Principal Home Page - Under Development'),
      ),
    );
  }
}