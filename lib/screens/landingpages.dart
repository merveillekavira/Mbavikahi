import 'package:flutter/material.dart';
import '../constant/constants.dart';

class LandingPages extends StatefulWidget {
  const LandingPages({super.key});

  @override
  State<LandingPages> createState() => _LandingPagesState();
}

class _LandingPagesState extends State<LandingPages> {
  // Liste des index des photos affichées pour chaque case
  late List<int> indices = List.generate(mesPhotos.length, (i) => i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes Photos'), centerTitle: true),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: mesPhotos.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () => setState(() {
              // Change la photo au clic (boucle automatique)
              indices[index] = (indices[index] + 1) % mesPhotos.length;
            }),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                alignment: Alignment.topRight, // Aligne automatiquement l'icône en haut à droite
                children: [
                  Positioned.fill(
                    child: Image.asset(mesPhotos[indices[index]], fit: BoxFit.cover),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(Icons.cached, color: Colors.white, size: 24),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}