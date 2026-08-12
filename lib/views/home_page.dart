// VUE — Page principale
// Utilise le contrôleur pour obtenir les données
// Délègue la logique au contrôleur

import 'package:flutter/material.dart';
import '../controllers/emission_controller.dart';
import '../models/emission.dart';
import 'detail_page.dart';
import 'widgets/grille_emission.dart';

class HomePage extends StatefulWidget {
  final EmissionController controller;

  const HomePage({super.key, required this.controller});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _indexNavigation = 0;

  @override
  void initState() {
    super.initState();
    // Chargement délégué au contrôleur
    widget.controller.chargerEmissions();
  }

  // ── Gestion du tap sur une émission ──────────
  void _onEmissionSelectionnee(Emission emission) {
    // 1. Informer le contrôleur
    widget.controller.selectionnerEmission(emission);

    // 2. La Vue gère la navigation
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(
          controller: widget.controller,
          emission:   emission,
        ),
      ),
    ).then((_) => widget.controller.reinitialiser());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ── AppBar ──────────────────────────────
      appBar: AppBar(
        backgroundColor: Colors.amber,
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Icon(Icons.search, color: Colors.black),
        ),
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color:      Colors.black,
            fontSize:   16,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.menu, color: Colors.black),
          ),
        ],
      ),

      // ── Corps ───────────────────────────────
      body: AnimatedBuilder(
        animation: widget.controller,
        builder: (context, _) {
          final ctrl = widget.controller;

          // Chargement
          if (ctrl.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.amber),
            );
          }

          // Erreur
          if (ctrl.erreur != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline,
                      size: 60, color: Colors.red),
                  const SizedBox(height: 12),
                  Text(ctrl.erreur!,
                      style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: ctrl.chargerEmissions,
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }

          // Liste chargée
          return GrilleEmissions(
            emissions:      ctrl.emissions,
            onEmissionTap:  _onEmissionSelectionnee,
          );
        },
      ),

      // ── Barre navigation bas ─────────────────
      bottomNavigationBar: BottomNavigationBar(
        currentIndex:      _indexNavigation,
        selectedItemColor: Colors.amber,
        onTap: (i) => setState(() => _indexNavigation = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home),   label: 'Accueil'),
          BottomNavigationBarItem(
              icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}