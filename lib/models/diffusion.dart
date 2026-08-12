// MODÈLE — Aucun import Flutter ici
// Représente une diffusion d'une émission
// avec génération aléatoire des données

import 'dart:math';

class Diffusion {
  final String nom;
  final String date;

  const Diffusion({
    required this.nom,
    required this.date,
  });

  /// Génère une liste aléatoire de diffusions
  /// — logique métier dans le modèle
  static List<Diffusion> genererAleatoires() {
    final random = Random();
    final noms   = [
      'Diffusion 1', 'Diffusion 2', 'Diffusion 3',
      'Diffusion 4', 'Diffusion 5',
    ]..shuffle(random);

    return List.generate(5, (i) {
      final mois = random.nextInt(9) + 1;
      final jour = random.nextInt(28) + 1;
      return Diffusion(
        nom:  noms[i],
        date: '2023-${mois.toString().padLeft(2, '0')}'
              '-${jour.toString().padLeft(2, '0')}',
      );
    });
  }

  @override
  String toString() => '$nom — $date';
}