import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/utils.dart';

class ServiceStepWidget extends StatelessWidget {
  final String stepNumber;
  final String title;
  final String body;
  final bool isLast;

  const ServiceStepWidget({
    required this.stepNumber,
    required this.title,
    required this.body,
    this.isLast = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              // Bulle du Numéro
              Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: primaryBlue,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  stepNumber,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              // Ligne de Séparation
              if (!isLast)
                Container(
                  width: 2,
                  height: 100,
                  color: primaryBlue.withOpacity(0.3),
                ),
            ],
          ),

          const SizedBox(width: 15),

          // Contenu de l'étape
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Titre de l'étape
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: primaryBlue,
                  ),
                ),
                const SizedBox(height: 8),
                // Description de l'étape
                Text(
                  body,
                  style: GoogleFonts.inter(
                    color: Colors.grey.shade700,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
