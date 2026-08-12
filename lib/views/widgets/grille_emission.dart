// VUE — Grille réactive des émissions
// Reçoit la liste et le callback onTap
// Aucune logique métier ici

import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';
import '../../models/emission.dart';
import 'carte_emission.dart';

class GrilleEmissions extends StatelessWidget {
  final List<Emission>         emissions;
  final Function(Emission)     onEmissionTap;

  const GrilleEmissions({
    super.key,
    required this.emissions,
    required this.onEmissionTap,
  });

  @override
  Widget build(BuildContext context) {
    if (emissions.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.tv_off, size: 60, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Aucune émission disponible',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ResponsiveGridList(
      desiredItemWidth: 160,
      minSpacing:       10,
      children: emissions
          .map((emission) => CarteEmission(
                emission: emission,
                // Remonte le tap vers la HomePage
                // qui appellera le contrôleur
                onTap: () => onEmissionTap(emission),
              ))
          .toList(),
    );
  }
}