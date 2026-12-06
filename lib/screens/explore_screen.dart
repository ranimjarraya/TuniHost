import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../data/host_data.dart';
import '../models/host.dart';
import 'experience_details_screen.dart';
import 'host_details_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String searchQuery = '';
  String selectedDestination = 'All';

  final List<String> destinations = [
    'All',
    'Tozeur',
    'Douz',
    'Matmata',
    'Tataouine',
    'Djerba',
    'Ksar Ghilane',
  ];

  final List<Map<String, dynamic>> experiences = const [
    {
      'title': 'Discover the Medina',
      'city': 'Sfax',
      'price': 45,
      'image': 'assets/images/medina.jpg',
      'category': 'Experiences',
    },
    {
      'title': 'Explore the Coast',
      'city': 'Mahdia',
      'price': 80,
      'image': 'assets/images/beach.jpg',
      'category': 'Trips',
    },
    {
      'title': 'Traditional Food',
      'city': 'Tunis',
      'price': 60,
      'image': 'assets/images/food.jpg',
      'category': 'Experiences',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredExperiences = experiences.where((experience) {
      final title = experience['title'].toString().toLowerCase();
      final city = experience['city'].toString().toLowerCase();

      return title.contains(searchQuery) || city.contains(searchQuery);
    }).toList();

    final filteredHosts = HostData.hosts.where((host) {
      final matchesSearch =
          host.name.toLowerCase().contains(searchQuery) ||
          host.city.toLowerCase().contains(searchQuery) ||
          host.region.toLowerCase().contains(searchQuery);

      final matchesDestination =
          selectedDestination == 'All' || host.city == selectedDestination;

      return matchesSearch && matchesDestination;
    }).toList();

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Explore Tunisia')),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Find your next adventure 🇹🇳',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Discover experiences and meet local hosts.',
            style: TextStyle(color: AppTheme.textGrey),
          ),

          const SizedBox(height: 20),

          TextField(
            onChanged: (value) {
              setState(() {
                searchQuery = value.toLowerCase().trim();
              });
            },
            decoration: const InputDecoration(
              hintText: 'Search places, experiences or hosts...',
              prefixIcon: Icon(Icons.search),
            ),
          ),

          const SizedBox(height: 28),

          const Text(
            'Experiences',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),

          const SizedBox(height: 15),

          if (filteredExperiences.isEmpty)
            const Text('No experiences found.')
          else
            ...filteredExperiences.map((experience) {
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ExperienceDetailsScreen(experience: experience),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(
                        experience['image'],
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),

                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              experience['title'],
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textDark,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  color: AppTheme.sunOrange,
                                  size: 18,
                                ),
                                const SizedBox(width: 4),
                                Text(experience['city']),
                              ],
                            ),

                            const SizedBox(height: 8),

                            Text(
                              '${experience['price']} TND / person',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryBlue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

          const SizedBox(height: 25),

          const Divider(),

          const SizedBox(height: 20),

          const Text(
            'Meet Local Hosts 🇹🇳',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Discover people who can help you experience Tunisia like a local.',
            style: TextStyle(color: AppTheme.textGrey),
          ),

          const SizedBox(height: 18),

          const Text(
            'Choose a destination',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: destinations.map((destination) {
              return ChoiceChip(
                label: Text(destination),
                selected: selectedDestination == destination,
                selectedColor: AppTheme.primaryBlue,
                labelStyle: TextStyle(
                  color: selectedDestination == destination
                      ? Colors.white
                      : AppTheme.textDark,
                ),
                onSelected: (selected) {
                  setState(() {
                    selectedDestination = destination;
                  });
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Available hosts',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
              Text(
                '${filteredHosts.length} hosts',
                style: const TextStyle(color: AppTheme.textGrey),
              ),
            ],
          ),

          const SizedBox(height: 14),

          if (filteredHosts.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Center(child: Text('No hosts found for this search.')),
              ),
            )
          else
            ...filteredHosts.map((host) {
              return HostCard(
                host: host,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HostDetailsScreen(host: host),
                    ),
                  ).then((_) {
                    setState(() {});
                  });
                },
              );
            }),
        ],
      ),
    );
  }
}

class HostCard extends StatelessWidget {
  final Host host;
  final VoidCallback onTap;

  const HostCard({super.key, required this.host, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: AppTheme.primaryBlue,
                child: Text(
                  host.city.substring(0, 1),
                  style: const TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      host.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppTheme.textDark,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 15,
                          color: AppTheme.sunOrange,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          host.city,
                          style: const TextStyle(color: AppTheme.textGrey),
                        ),
                      ],
                    ),

                    const SizedBox(height: 7),

                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          '${host.rating.toStringAsFixed(1)} (${host.reviewCount})',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),

                    const SizedBox(height: 7),

                    Text(
                      '${host.price} TND / person',
                      style: const TextStyle(
                        color: AppTheme.primaryBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 7),

                    Text(
                      host.specialties.take(2).join(' • '),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textGrey,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppTheme.textGrey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
