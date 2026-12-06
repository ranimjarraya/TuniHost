import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ExperienceDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> experience;

  const ExperienceDetailsScreen({super.key, required this.experience});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Experience Details')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              experience['image'],
              width: double.infinity,
              height: 260,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    experience['title'],
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      const Icon(Icons.location_on, color: AppTheme.sunOrange),
                      const SizedBox(width: 6),
                      Text(
                        experience['city'],
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppTheme.textGrey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Text(
                    '${experience['price']} TND / person',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryBlue,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'About this experience',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Discover Tunisia with a local host and enjoy '
                    'an authentic experience. Explore the culture, '
                    'traditions and hidden gems of the destination.',
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.6,
                      color: AppTheme.textGrey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
