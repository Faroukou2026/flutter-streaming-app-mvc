// VUE — Widget carte d'une émission
// Reçoit les données via constructeur
// Aucune logique métier ici

import 'package:flutter/material.dart';
import '../../models/emission.dart';

class CarteEmission extends StatelessWidget {
  final Emission    emission;
  final VoidCallback onTap;

  const CarteEmission({
    super.key,
    required this.emission,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: GestureDetector(
          // La Vue remonte le tap au Contrôleur
          // via le callback onTap
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Image avec Hero ───────────────
              Hero(
                tag: emission.id,
                child: Image.asset(
                  emission.imagePath,
                  height:  140,
                  width:   double.infinity,
                  fit:     BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 140,
                    color:  Colors.grey.shade300,
                    child:  const Icon(
                      Icons.image_not_supported,
                      size:  40,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),

              // ── Infos de l'émission ───────────
              Container(
                color:   Colors.white,
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      emission.nom,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize:   13,
                      ),
                      maxLines:  1,
                      overflow:  TextOverflow.ellipsis,
                    ),
                    Text(
                      emission.chaineRadio,
                      style: TextStyle(
                        color:    Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}