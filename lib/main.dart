// POINT D'ENTRÉE — Version MVC
// Crée le contrôleur et l'injecte dans la Vue

import 'package:flutter/material.dart';
import 'controllers/emission_controller.dart';
import 'views/home_page.dart';

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    // Contrôleur créé une seule fois ici
    final controller = EmissionController();

    return MaterialApp(
      title:                    'Streaming MVC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.amber,
        useMaterial3:    true,
      ),
      // Contrôleur injecté dans la page principale
      home: HomePage(controller: controller),
    );
  }
}