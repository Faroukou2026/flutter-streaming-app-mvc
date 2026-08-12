//  CONTRÔLEUR — Coordination entre Modèle et Vue
// Pas de widgets ici, pas de Navigator.push direct
// Utilise ChangeNotifier pour notifier la Vue

import 'package:flutter/foundation.dart';
import '../models/emission.dart';
import '../models/diffusion.dart';

class EmissionController extends ChangeNotifier {

  // ── Données privées ───────────────────────────
  List<Emission> _emissions = [];
  Emission?      _emissionSelectionnee;
  List<Diffusion> _diffusions = [];
  bool           _isLoading  = false;
  String?        _erreur;

  // ── Getters publics pour la Vue ───────────────
  List<Emission>  get emissions            => List.unmodifiable(_emissions);
  Emission?       get emissionSelectionnee => _emissionSelectionnee;
  List<Diffusion> get diffusions           => List.unmodifiable(_diffusions);
  bool            get isLoading            => _isLoading;
  String?         get erreur               => _erreur;

  // ── Chargement des émissions ──────────────────
  /// Simule un chargement de données (mock)
  Future<void> chargerEmissions() async {
    _isLoading = true;
    _erreur    = null;
    notifyListeners();

    try {
      // Simulation d'un délai réseau
      await Future.delayed(const Duration(milliseconds: 500));

      _emissions = [
        const Emission(
          id:         'documentaires',
          nom:        'Documentaires',
          chaineRadio:'Radio 4',
          imagePath:  'assets/images/doc.jpg',
        ),
        const Emission(
          id:         'mode',
          nom:        'Tendances Mode',
          chaineRadio:'Radio 3',
          imagePath:  'assets/images/mode.jpg',
        ),
        const Emission(
          id:         'crime',
          nom:        'Enquêtes Criminelles',
          chaineRadio:'Radio 2',
          imagePath:  'assets/images/crime.jpg',
        ),
        const Emission(
          id:         'foot',
          nom:        'Match de Foot',
          chaineRadio:'Radio 5',
          imagePath:  'assets/images/foot.jpg',
        ),
        const Emission(
          id:         'meteo',
          nom:        'Streaming Météo',
          chaineRadio:'Radio 1',
          imagePath:  'assets/images/meteo.jpg',
        ),
        const Emission(
          id:         'news',
          nom:        'Que des news',
          chaineRadio:'Radio 4',
          imagePath:  'assets/images/news.jpg',
        ),
      ];
    } catch (e) {
      _erreur = 'Erreur de chargement : $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ── Sélection d'une émission ──────────────────
  /// Prépare la navigation — la Vue se charge
  /// d'appeler Navigator.push
  void selectionnerEmission(Emission emission) {
    _emissionSelectionnee = emission;
    // Génération des diffusions via le modèle
    _diffusions = Diffusion.genererAleatoires();
    notifyListeners();
  }

  // ── Réinitialisation ──────────────────────────
  void reinitialiser() {
    _emissionSelectionnee = null;
    _diffusions           = [];
    notifyListeners();
  }

  // ── Recherche d'émissions ─────────────────────
  List<Emission> rechercherEmissions(String query) {
    if (query.trim().isEmpty) return _emissions;
    final q = query.toLowerCase();
    return _emissions.where((e) =>
      e.nom.toLowerCase().contains(q) ||
      e.chaineRadio.toLowerCase().contains(q)
    ).toList();
  }
}