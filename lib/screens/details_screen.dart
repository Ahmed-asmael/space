import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/planet_model.dart';
import '../widgets/space_app_bar.dart';

class DetailsScreen extends StatelessWidget {
  final Planet planet;

  const DetailsScreen({super.key, required this.planet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SpaceAppBar(
              topTitle: planet.name,
              bottomTitle: planet.title,
              showBackButton: true,
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Image.asset(
                  planet.image,
                  height: 280,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'About',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    planet.about,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildStatRow('Distance from Sun (km)', planet.distanceFromSun),
                  _buildStatRow('Length of Day (hours)', planet.lengthOfDay),
                  _buildStatRow('Orbital Period (Earth years)', planet.orbitalPeriod),
                  _buildStatRow('Radius (km)', planet.radius),
                  _buildStatRow('Mass (kg)', planet.mass),
                  _buildStatRow('Gravity (m/s²)', planet.gravity),
                  _buildStatRow('Surface Area (km²)', planet.surfaceArea),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        '$label : $value',
        style: const TextStyle(
          color: AppColors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}