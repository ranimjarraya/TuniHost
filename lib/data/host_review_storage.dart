import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/host.dart';

class HostReviewStorage {
  static const String storageKey = 'tunihost_host_reviews';

  static Future<void> loadReviews(List<Host> hosts) async {
    final prefs = await SharedPreferences.getInstance();

    final savedData = prefs.getString(storageKey);

    if (savedData == null) return;

    final Map<String, dynamic> decoded = jsonDecode(savedData);

    for (final host in hosts) {
      final savedReviews = decoded[host.id];

      if (savedReviews == null) continue;

      for (final item in savedReviews) {
        final reviewData = Map<String, dynamic>.from(item);

        host.reviews.add(
          HostReview(
            guestName: reviewData['guestName'],
            comment: reviewData['comment'],
            rating: reviewData['rating'],
          ),
        );
      }

      host.recalculateRating();
    }
  }

  static Future<void> saveReview(String hostId, HostReview review) async {
    final prefs = await SharedPreferences.getInstance();

    final savedData = prefs.getString(storageKey);

    Map<String, dynamic> allReviews = {};

    if (savedData != null) {
      allReviews = Map<String, dynamic>.from(jsonDecode(savedData));
    }

    List<dynamic> hostReviews = List<dynamic>.from(allReviews[hostId] ?? []);

    hostReviews.add({
      'guestName': review.guestName,
      'comment': review.comment,
      'rating': review.rating,
    });

    allReviews[hostId] = hostReviews;

    await prefs.setString(storageKey, jsonEncode(allReviews));
  }
}
