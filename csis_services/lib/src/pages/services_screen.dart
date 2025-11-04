import 'package:flutter/material.dart';
import 'package:csis_services/csis_services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/utils.dart';
import 'ServiceDetailsScreen.dart';
import '../Widget/ServiceCard.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  // Initialisation des services
  final cloud = CloudService();
  final cyber = CyberSecurityService();
  final dev = DevelopmentService();
  final digital = DigitalTransformationService();
  final it = EnterpriseITService();
  final infra = InfrastructureOperationsService();

  late final List<Map<String, dynamic>> _serviceData;

  @override
  void initState() {
    super.initState();
    // Liste des services avec leurs données
    _serviceData = [
      {
        'title': "Informatique d'entreprise",
        'description': it.getDescription(),
        'icon': Icons.business_center_rounded,
      },
      {
        'title': "Opérations d'infrastructure",
        'description': infra.getDescription(),
        'icon': Icons.settings_suggest_rounded,
      },
      {
        'title': "Cloud computing",
        'description': cloud.getDescription(),
        'icon': Icons.cloud_upload_rounded,
      },
      {
        'title': "Transformation Digitale",
        'description': digital.getDescription(),
        'icon': Icons.rocket_launch_rounded,
      },
      {
        'title': "Développement de logiciel",
        'description': dev.getDescription(),
        'icon': Icons.code_rounded,
      },
      {
        'title': "Cyber-sécurité",
        'description': cyber.getDescription(),
        'icon': Icons.verified_user_rounded,
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final crossAxisCount = screenWidth > 800
        ? 3
        : screenWidth > 500
        ? 2
        : 1;

    final childAspectRatio = crossAxisCount == 3
        ? 1.15
        : crossAxisCount == 2
        ? 1.0
        : 1.6;

    return Scaffold(
      backgroundColor: Colors.white,
      // app Bar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        toolbarHeight: 70,

        //logo de csis
        leading: Padding(
          padding: const EdgeInsets.only(left: 5.0),
          child: Image.asset(
            'packages/csis_services/asset/csisimg.PNG',
            height: 40,
            fit: BoxFit.contain,
          ),
        ),

        //titre
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "CYBER AND SYSTEM",
              style: GoogleFonts.poppins(
                color: primaryBlue,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              "INFORMATION SOLUTIONS",
              style: GoogleFonts.poppins(
                color: primaryBlue,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Nos services",
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 12),

            //Cards
            Expanded(
              child: GridView.builder(
                itemCount: _serviceData.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: childAspectRatio,
                ),
                itemBuilder: (context, index) {
                  final data = _serviceData[index];
                  return ServiceCard(
                    title: data['title'],
                    description: data['description'],
                    icon: data['icon'],
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => ServiceDetailsScreen(
                            title: data['title'],
                            description: data['description'],
                            icon: data['icon'],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
