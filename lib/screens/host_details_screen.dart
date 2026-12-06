import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/host.dart';
import '../theme/app_theme.dart';
import '../data/host_review_storage.dart';

class HostDetailsScreen extends StatefulWidget {
  final Host host;

  const HostDetailsScreen({super.key, required this.host});

  @override
  State<HostDetailsScreen> createState() => _HostDetailsScreenState();
}

class _HostDetailsScreenState extends State<HostDetailsScreen> {
  Host get host => widget.host;

  Future<void> openContact(String? value, String type) async {
    if (value == null || value.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Contact details are not available yet.')),
      );
      return;
    }

    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$type copied to clipboard.')));
  }

  Future<void> addReview() async {
    final nameController = TextEditingController();
    final commentController = TextEditingController();

    int selectedRating = 5;

    try {
      final HostReview? review = await showDialog<HostReview>(
        context: context,
        builder: (dialogContext) {
          return StatefulBuilder(
            builder: (context, updateDialog) {
              return AlertDialog(
                title: const Text('Write a review'),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Your name',
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: commentController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Your experience',
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text('Your rating'),
                      Slider(
                        value: selectedRating.toDouble(),
                        min: 1,
                        max: 5,
                        divisions: 4,
                        label: '$selectedRating stars',
                        onChanged: (value) {
                          updateDialog(() {
                            selectedRating = value.round();
                          });
                        },
                      ),
                      Text('$selectedRating / 5 stars'),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (nameController.text.trim().isEmpty ||
                          commentController.text.trim().isEmpty) {
                        return;
                      }

                      Navigator.pop(
                        dialogContext,
                        HostReview(
                          guestName: nameController.text.trim(),
                          comment: commentController.text.trim(),
                          rating: selectedRating,
                        ),
                      );
                    },
                    child: const Text('Submit'),
                  ),
                ],
              );
            },
          );
        },
      );

      // The dialog is now closed. Update the profile safely.
      if (review != null && mounted) {
        await HostReviewStorage.saveReview(host.id, review);

        if (!mounted) return;

        setState(() {
          host.addReview(review);
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Review saved successfully!')),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not save review.')));

      debugPrint('Review error: $e');
    } finally {
      nameController.dispose();
      commentController.dispose();
    }
  }

  Widget informationSection(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items.map((item) {
            return Chip(label: Text(item));
          }).toList(),
        ),
        const SizedBox(height: 22),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Host Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: AppTheme.primaryBlue,
              child: Text(
                host.city.substring(0, 1),
                style: const TextStyle(
                  fontSize: 40,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          Text(
            host.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            '${host.city}, ${host.region}',
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppTheme.textGrey),
          ),

          const SizedBox(height: 12),

          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 5,
              children: [
                const Icon(Icons.star, color: Colors.amber),
                Text(
                  '${host.rating.toStringAsFixed(1)} / 5',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '(${host.reviewCount} demo reviews)',
                  style: const TextStyle(color: AppTheme.textGrey),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          const Center(child: Chip(label: Text('DEMO PROFILE – NOT VERIFIED'))),

          const SizedBox(height: 25),

          const Text(
            'About the host',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),

          const SizedBox(height: 8),

          Text(host.introduction),

          const SizedBox(height: 22),

          Row(
            children: [
              const Icon(Icons.work_outline, color: AppTheme.primaryBlue),
              const SizedBox(width: 10),
              Text('${host.yearsOfExperience} years of experience'),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              const Icon(Icons.location_on, color: AppTheme.primaryBlue),
              const SizedBox(width: 10),
              Expanded(child: Text(host.meetingPoint)),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              const Icon(Icons.payments_outlined, color: AppTheme.primaryBlue),
              const SizedBox(width: 10),
              Text('From ${host.price} TND / person'),
            ],
          ),

          const SizedBox(height: 25),

          informationSection('Languages', host.languages),
          informationSection('Specialties', host.specialties),
          informationSection('Experiences offered', host.activities),
          informationSection('Availability', host.availability),

          const Text(
            'Contact this host',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),

          const SizedBox(height: 12),

          ElevatedButton.icon(
            onPressed: host.whatsapp == null
                ? null
                : () => openContact(host.whatsapp, 'whatsapp'),
            icon: const Icon(Icons.chat),
            label: const Text('Contact on WhatsApp'),
          ),

          const SizedBox(height: 8),

          OutlinedButton.icon(
            onPressed: host.phone == null
                ? null
                : () => openContact(host.phone, 'phone'),
            icon: const Icon(Icons.phone),
            label: const Text('Call host'),
          ),

          const SizedBox(height: 8),

          OutlinedButton.icon(
            onPressed: host.email == null
                ? null
                : () => openContact(host.email, 'email'),
            icon: const Icon(Icons.email_outlined),
            label: const Text('Send email'),
          ),

          const SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Guest reviews',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
              TextButton(
                onPressed: addReview,
                child: const Text('Write a review'),
              ),
            ],
          ),

          const SizedBox(height: 10),

          ...host.reviews.reversed.map((review) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.guestName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: List.generate(
                        5,
                        (index) => Icon(
                          index < review.rating
                              ? Icons.star
                              : Icons.star_border,
                          color: Colors.amber,
                          size: 19,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(review.comment),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
