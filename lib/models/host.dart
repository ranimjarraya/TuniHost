class HostReview {
  final String guestName;
  final String comment;
  final int rating;

  HostReview({
    required this.guestName,
    required this.comment,
    required this.rating,
  });
}

class Host {
  final String id;
  final String name;
  final String city;
  final String region;
  final String introduction;
  final String meetingPoint;
  final List<String> languages;
  final List<String> specialties;
  final List<String> activities;
  final List<String> availability;
  final int yearsOfExperience;
  final int price;
  final String? phone;
  final String? whatsapp;
  final String? email;

  double rating;
  final List<HostReview> reviews;

  Host({
    required this.id,
    required this.name,
    required this.city,
    required this.region,
    required this.introduction,
    required this.meetingPoint,
    required this.languages,
    required this.specialties,
    required this.activities,
    required this.availability,
    required this.yearsOfExperience,
    required this.price,
    this.phone,
    this.whatsapp,
    this.email,
    required this.rating,
    required this.reviews,
  });

  int get reviewCount => reviews.length;

  void addReview(HostReview review) {
    reviews.add(review);
    recalculateRating();
  }

  void recalculateRating() {
    if (reviews.isEmpty) {
      rating = 0;
      return;
    }

    final total = reviews.fold<int>(0, (sum, item) => sum + item.rating);

    rating = total / reviews.length;
  }
}
