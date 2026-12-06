import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'explore_screen.dart';
import 'experience_details_screen.dart';
import 'bookings_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = '';
  int selectedCategory = 0;

  final List<String> categories = [
    'All',
    'Experiences',
    'Trips',
    'Stays',
    'Transport',
  ];

  final List<Map<String, dynamic>> experiences = [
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
      final category = experience['category'].toString();

      final matchesSearch =
          title.contains(searchQuery) || city.contains(searchQuery);

      final selectedCategoryName = categories[selectedCategory];

      final matchesCategory =
          selectedCategoryName == 'All' || category == selectedCategoryName;

      return matchesSearch && matchesCategory;
    }).toList();
    return Scaffold(
      backgroundColor: AppTheme.background,

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Header
            Row(
              children: [
                Image.asset(
                  'assets/images/tunihost_logo.png',
                  width: 65,
                  height: 65,
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Notifications coming soon!'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.notifications_outlined),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Welcome text
            const Text(
              'Hello, Traveler! 👋',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Discover Tunisia through the eyes of locals.',
              style: TextStyle(fontSize: 15, color: AppTheme.textGrey),
            ),

            const SizedBox(height: 24),

            // Search bar
            TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value.toLowerCase();
                });
              },
              decoration: const InputDecoration(
                hintText: 'Where do you want to explore?',
                prefixIcon: Icon(Icons.search),
                suffixIcon: Icon(Icons.tune),
              ),
            ),

            const SizedBox(height: 28),

            // Categories
            const Text(
              'Explore categories',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),

            const SizedBox(height: 14),

            SizedBox(
              height: 42,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final isSelected = selectedCategory == index;

                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ChoiceChip(
                      label: Text(categories[index]),
                      selected: isSelected,
                      selectedColor: AppTheme.primaryBlue,
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : AppTheme.textDark,
                      ),
                      onSelected: (selected) {
                        setState(() {
                          selectedCategory = index;
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            // Featured experiences title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Featured experiences',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ExploreScreen(),
                      ),
                    );
                  },
                  child: const Text('See all'),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Experience cards
            SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filteredExperiences.length,
                itemBuilder: (context, index) {
                  final experience = filteredExperiences[index];

                  return Container(
                    width: 190,
                    margin: const EdgeInsets.only(right: 14),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ExperienceDetailsScreen(
                                experience: experience,
                              ),
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Image placeholder
                            Image.asset(
                              experience['image'],
                              height: 115,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    experience['title'],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    experience['city'],
                                    style: const TextStyle(
                                      color: AppTheme.textGrey,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    '${experience['price']} TND / person',
                                    style: const TextStyle(
                                      color: AppTheme.primaryBlue,
                                      fontWeight: FontWeight.bold,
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
                },
              ),
            ),

            const SizedBox(height: 28),

            // Popular destinations
            const Text(
              'Popular destinations',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark,
              ),
            ),

            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                children: [
                  Icon(Icons.location_on, color: AppTheme.sunOrange, size: 30),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Explore Tunis, Sfax, Sousse, '
                      'Djerba and more!',
                      style: TextStyle(fontSize: 15, color: AppTheme.textDark),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),

      // Bottom navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: AppTheme.primaryBlue,
        unselectedItemColor: AppTheme.textGrey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ExploreScreen()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const BookingsScreen()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          }
        },
      ),
    );
  }
}
