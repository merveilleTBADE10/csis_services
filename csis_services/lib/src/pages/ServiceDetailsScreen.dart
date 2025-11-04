//Cette page nous permet d'afficher les descriptions des services de manière plus stylée.
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../Widget/QuotationForm.dart';
import '../Widget/ServiceStepWidget.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const ServiceDetailsScreen({
    required this.title,
    required this.description,
    required this.icon,
    super.key,
  });

  Widget _buildStepsList(BuildContext context, String fullText) {
    final RegExp stepStartRegex = RegExp(r'\n\s*\n\d+\.\s');
    int firstStepIndex = fullText.indexOf(stepStartRegex);

    final List<Widget> widgets = [];

    // Style de base pour les descriptions non numérotées
    final TextStyle baseStyle = GoogleFonts.inter(
      color: Colors.grey.shade700,
      fontSize: 16,
      height: 1.5,
    );

    // Gestion de la Description Générale
    if (firstStepIndex != -1) {
      String generalDescription = fullText.substring(0, firstStepIndex).trim();

      final generalParts = generalDescription.split(RegExp(r'\n\n'));

      for (String part in generalParts) {
        if (part.trim().isNotEmpty) {
          widgets.add(
            Text(
              part.trim(),
              style: baseStyle.copyWith(
                // Mise en gras si le paragraphe se termine par un double point
                fontWeight: part.trim().endsWith(':')
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: part.trim().endsWith(':')
                    ? Colors.black
                    : Colors.grey.shade700,
              ),
            ),
          );
          widgets.add(const SizedBox(height: 10));
        }
      }
      // Espacement avant les bulles
      widgets.add(const SizedBox(height: 15));

      String remainingText = fullText.substring(firstStepIndex).trim();

      // Analyse et division des étapes numérotées
      final RegExp stepSeparator = RegExp(
        r'(?:\n|\n\n)(?=\d+\.\s)',
        multiLine: true,
      );

      // On s'assure que le début est géré, puis on split le reste.
      final stepsRaw = remainingText.split(stepSeparator);

      List<Map<String, String>> stepsData = [];

      for (String rawStep in stepsRaw) {
        rawStep = rawStep.trim();
        if (rawStep.isEmpty) continue;

        // Détection d'une étape
        final RegExp numRegex = RegExp(r'^(\d+)\.\s*(.*)', multiLine: true);
        final match = numRegex.firstMatch(rawStep);

        if (match != null) {
          String stepNumber = match.group(1)!;
          String content = match.group(2)!;

          // Séparer le Titre du Corps
          int colonIndex = content.indexOf(':');
          String stepTitle;
          String stepBody;

          if (colonIndex != -1) {
            // Le titre est avant le premier ':'
            stepTitle = content.substring(0, colonIndex).trim();
            stepBody = content.substring(colonIndex + 1).trim();
          } else {
            // Cas où le titre n'a pas de ':'
            stepTitle = content.trim();
            stepBody = '';
          }

          stepsData.add({
            'number': stepNumber,
            'title': stepTitle,
            'body': stepBody
                .replaceAll('\n', ' ')
                .replaceAll(RegExp(r'\s+'), ' '),
          });
        }
      }

      // Construction des ServiceStepWidget
      for (int i = 0; i < stepsData.length; i++) {
        widgets.add(
          ServiceStepWidget(
            stepNumber: stepsData[i]['number']!,
            title: stepsData[i]['title']!,
            body: stepsData[i]['body']!,
            isLast: i == stepsData.length - 1,
          ),
        );
      }
    } else {
      // Si aucune étape numérotée n'est trouvée
      widgets.add(Text(fullText, style: baseStyle));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 15),

            // Descrisption
            _buildStepsList(context, description),

            const SizedBox(height: 25),

            // Formulaire
            const QuotationForm(),
          ],
        ),
      ),
    );
  }
}
