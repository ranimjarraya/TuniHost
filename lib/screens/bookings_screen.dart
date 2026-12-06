import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../data/booking_data.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  final TextEditingController nameController = TextEditingController();

  String? selectedExperience;
  int numberOfPeople = 1;
  DateTime? selectedDate;

  bool isLoading = true;

  final List<String> experiences = [
    'Discover the Medina',
    'Explore the Coast',
    'Traditional Food',
  ];

  @override
  void initState() {
    super.initState();
    loadSavedBookings();
  }

  Future<void> loadSavedBookings() async {
    await BookingData.loadBookings();

    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> chooseDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> submitBooking() async {
    if (nameController.text.trim().isEmpty ||
        selectedExperience == null ||
        selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete all fields.')),
      );
      return;
    }

    await BookingData.addBooking({
      'name': nameController.text.trim(),
      'experience': selectedExperience!,
      'people': numberOfPeople,
      'date': selectedDate!.toIso8601String(),
      'status': 'Pending',
    });

    if (!mounted) return;

    setState(() {
      nameController.clear();
      selectedExperience = null;
      numberOfPeople = 1;
      selectedDate = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking saved successfully! 🎉')),
    );
  }

  Future<void> changeBookingStatus(int index, String status) async {
    await BookingData.updateStatus(index, status);

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> removeBooking(int index) async {
    await BookingData.deleteBooking(index);

    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Book an Experience')),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text(
                  'Plan your Tunisian adventure 🇹🇳',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Fill in the details to request your booking.',
                  style: TextStyle(color: AppTheme.textGrey),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Your name',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    hintText: 'Enter your name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Choose an experience',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                DropdownButtonFormField<String>(
                  initialValue: selectedExperience,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.explore_outlined),
                  ),
                  hint: const Text('Select an experience'),
                  items: experiences.map((experience) {
                    return DropdownMenuItem(
                      value: experience,
                      child: Text(experience),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedExperience = value;
                    });
                  },
                ),

                const SizedBox(height: 20),

                const Text(
                  'Number of people',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Travelers'),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                if (numberOfPeople > 1) {
                                  setState(() {
                                    numberOfPeople--;
                                  });
                                }
                              },
                              icon: const Icon(Icons.remove_circle_outline),
                            ),

                            Text(
                              '$numberOfPeople',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                setState(() {
                                  numberOfPeople++;
                                });
                              },
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Choose a date',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                OutlinedButton.icon(
                  onPressed: chooseDate,
                  icon: const Icon(Icons.calendar_month),
                  label: Text(
                    selectedDate == null
                        ? 'Select a date'
                        : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                  ),
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: submitBooking,
                  child: const Text('Submit Booking Request'),
                ),

                const SizedBox(height: 35),

                const Text(
                  'My Bookings',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),

                const SizedBox(height: 15),

                if (BookingData.bookings.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(
                        child: Text(
                          'You have no bookings yet.',
                          style: TextStyle(color: AppTheme.textGrey),
                        ),
                      ),
                    ),
                  )
                else
                  ...BookingData.bookings.asMap().entries.toList().reversed.map((
                    entry,
                  ) {
                    final index = entry.key;
                    final booking = entry.value;

                    final date = DateTime.parse(booking['date'].toString());

                    final status = booking['status'] ?? 'Pending';

                    return Card(
                      margin: const EdgeInsets.only(bottom: 14),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            ListTile(
                              leading: const CircleAvatar(
                                child: Icon(Icons.explore),
                              ),
                              title: Text(
                                booking['experience'].toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(
                                'Name: ${booking['name']}\n'
                                'Travelers: ${booking['people']}\n'
                                'Date: ${date.day}/${date.month}/${date.year}',
                              ),
                              isThreeLine: true,
                            ),

                            const Divider(),

                            Row(
                              children: [
                                const Text('Status:'),
                                const Spacer(),

                                DropdownButton<String>(
                                  value: status,
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'Pending',
                                      child: Text('Pending'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'Confirmed',
                                      child: Text('Confirmed'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'Cancelled',
                                      child: Text('Cancelled'),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    if (value != null) {
                                      changeBookingStatus(index, value);
                                    }
                                  },
                                ),

                                IconButton(
                                  tooltip: 'Delete booking',
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    removeBooking(index);
                                  },
                                ),
                              ],
                            ),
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
