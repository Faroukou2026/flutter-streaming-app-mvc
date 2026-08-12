// VUE — Page de détail d'une émission
// Reçoit l'émission et le contrôleur
// Affiche les diffusions générées par le modèle

import 'package:flutter/material.dart';
import '../controllers/emission_controller.dart';
import '../models/emission.dart';

class DetailPage extends StatelessWidget {
  final EmissionController controller;
  final Emission           emission;

  const DetailPage({
    super.key,
    required this.controller,
    required this.emission,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ── AppBar transparente ──────────────────
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation:       0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.deepPurple),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.favorite_border, color: Colors.deepPurple),
          ),
        ],
      ),

      body: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          final diffusions = controller.diffusions;

          return Column(
            children: [
              // ── Image Hero ─────────────────────
              Hero(
                tag: emission.id,
                child: Image.asset(
                  emission.imagePath,
                  height: 280,
                  width:  double.infinity,
                  fit:    BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 280,
                    color:  Colors.grey.shade300,
                    child:  const Icon(
                      Icons.image_not_supported,
                      size:  60, color: Colors.grey,
                    ),
                  ),
                ),
              ),

              // ── Titre ──────────────────────────
              Container(
                width:   double.infinity,
                color:   Colors.deepPurple,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      emission.nom,
                      style: const TextStyle(
                        color:      Colors.white,
                        fontSize:   22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      emission.chaineRadio,
                      style: const TextStyle(
                        color:    Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Liste des diffusions ────────────
              Expanded(
                child: ListView.builder(
                  padding:     const EdgeInsets.all(16),
                  itemCount:   diffusions.length,
                  itemBuilder: (context, index) {
                    final d = diffusions[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${d.nom} - ',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const Icon(
                            Icons.volume_up,
                            size:  20,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Date: ${d.date}',
                            style: const TextStyle(
                              fontSize: 13,
                              color:    Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}