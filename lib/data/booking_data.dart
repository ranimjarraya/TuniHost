import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class BookingData {
  static List<Map<String, dynamic>> bookings = [];

  static const String storageKey = 'tunihost_bookings';

  static Future<void> loadBookings() async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getString(storageKey);

    if (savedData != null) {
      final List decoded = jsonDecode(savedData);

      bookings = decoded.map((item) {
        return Map<String, dynamic>.from(item);
      }).toList();
    }
  }

  static Future<void> saveBookings() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(storageKey, jsonEncode(bookings));
  }

  static Future<void> addBooking(Map<String, dynamic> booking) async {
    bookings.add(booking);
    await saveBookings();
  }

  static Future<void> deleteBooking(int index) async {
    bookings.removeAt(index);
    await saveBookings();
  }

  static Future<void> updateStatus(int index, String status) async {
    bookings[index]['status'] = status;
    await saveBookings();
  }
}
