// MODÈLE — Aucun import Flutter ici
// Représente une émission de streaming

class Emission {
  final String id;
  final String nom;
  final String chaineRadio;
  final String imagePath;

  const Emission({
    required this.id,
    required this.nom,
    required this.chaineRadio,
    required this.imagePath,
  });
}