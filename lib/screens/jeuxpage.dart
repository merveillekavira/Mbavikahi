import 'package:flutter/material.dart';

class JeuxPage extends StatelessWidget {
  final String imagePath;

  const JeuxPage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détail'),
      ),
      body: Center(
        child: Image.asset(imagePath),
      ),
    );
  }
}