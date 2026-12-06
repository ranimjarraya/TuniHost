import '../models/host.dart';

class HostData {
  static final List<Host> hosts = [
    Host(
      id: 'host1',
      name: 'Demo Host – Tozeur',
      city: 'Tozeur',
      region: 'Southwest Tunisia',
      introduction: 'A demonstration profile for a local guide offering oasis discovery and cultural experiences in Tozeur.',
      meetingPoint: 'Tozeur city centre – meeting point to be confirmed',
      languages: ['Arabic', 'French', 'English'],
      specialties: ['Oasis tours', 'Local culture', 'Photography'],
      activities: [
        'Explore the Tozeur oasis',
        'Discover traditional architecture',
        'Local food discovery',
      ],
      availability: ['Monday', 'Wednesday', 'Friday', 'Saturday'],
      yearsOfExperience: 5,
      price: 50,
      rating: 4.9,
      reviews: [
        HostReview(
          guestName: 'Demo Guest',
          comment: 'A wonderful introduction to the oasis.',
          rating: 5,
        ),
        HostReview(
          guestName: 'Demo Guest',
          comment: 'Interesting cultural experience.',
          rating: 5,
        ),
      ],
    ),

    Host(
      id: 'host2',
      name: 'Demo Host – Douz',
      city: 'Douz',
      region: 'Kebili Governorate',
      introduction:
          'A demonstration profile for Sahara adventures and desert discovery.',
      meetingPoint: 'Douz town centre – meeting point to be confirmed',
      languages: ['Arabic', 'French'],
      specialties: ['Sahara', 'Desert culture', 'Camel experiences'],
      activities: [
        'Discover the Sahara',
        'Learn about desert traditions',
        'Sunset desert experience',
      ],
      availability: ['Tuesday', 'Thursday', 'Saturday'],
      yearsOfExperience: 7,
      price: 90,
      rating: 4.8,
      reviews: [
        HostReview(
          guestName: 'Demo Guest',
          comment: 'An unforgettable desert experience.',
          rating: 5,
        ),
        HostReview(
          guestName: 'Demo Guest',
          comment: 'Very interesting trip.',
          rating: 4,
        ),
      ],
    ),

    Host(
      id: 'host3',
      name: 'Demo Host – Matmata',
      city: 'Matmata',
      region: 'Gabes Governorate',
      introduction: 'A demonstration profile focused on traditional Berber heritage and architecture.',
      meetingPoint: 'Matmata village – meeting point to be confirmed',
      languages: ['Arabic', 'French', 'English'],
      specialties: ['Heritage', 'Architecture', 'Local traditions'],
      activities: [
        'Discover troglodyte houses',
        'Explore local traditions',
        'Traditional food discovery',
      ],
      availability: ['Monday', 'Thursday', 'Sunday'],
      yearsOfExperience: 4,
      price: 45,
      rating: 4.7,
      reviews: [
        HostReview(
          guestName: 'Demo Guest',
          comment: 'Loved learning about traditional houses.',
          rating: 5,
        ),
        HostReview(
          guestName: 'Demo Guest',
          comment: 'A nice cultural visit.',
          rating: 4,
        ),
      ],
    ),

    Host(
      id: 'host4',
      name: 'Demo Host – Tataouine',
      city: 'Tataouine',
      region: 'Southeast Tunisia',
      introduction: 'A demonstration profile for discovering southern Tunisian heritage and architecture.',
      meetingPoint: 'Tataouine town centre – meeting point to be confirmed',
      languages: ['Arabic', 'French'],
      specialties: ['Ksour', 'History', 'Photography'],
      activities: [
        'Discover traditional ksour',
        'Explore local heritage',
        'Discover southern landscapes',
      ],
      availability: ['Wednesday', 'Friday', 'Sunday'],
      yearsOfExperience: 6,
      price: 60,
      rating: 4.9,
      reviews: [
        HostReview(
          guestName: 'Demo Guest',
          comment: 'Beautiful places and great stories.',
          rating: 5,
        ),
        HostReview(
          guestName: 'Demo Guest',
          comment: 'A memorable cultural visit.',
          rating: 5,
        ),
      ],
    ),

    Host(
      id: 'host5',
      name: 'Demo Host – Djerba',
      city: 'Djerba',
      region: 'Medenine Governorate',
      introduction: 'A demonstration profile for island culture, food and traditional crafts.',
      meetingPoint: 'Houmt Souk – meeting point to be confirmed',
      languages: ['Arabic', 'French', 'English'],
      specialties: ['Island culture', 'Food', 'Traditional crafts'],
      activities: [
        'Explore Houmt Souk',
        'Discover local food',
        'Visit traditional craft areas',
      ],
      availability: ['Monday', 'Tuesday', 'Thursday', 'Saturday'],
      yearsOfExperience: 8,
      price: 55,
      rating: 4.8,
      reviews: [
        HostReview(
          guestName: 'Demo Guest',
          comment: 'A lovely way to discover the island.',
          rating: 5,
        ),
        HostReview(
          guestName: 'Demo Guest',
          comment: 'Great local culture experience.',
          rating: 4,
        ),
      ],
    ),

    Host(
      id: 'host6',
      name: 'Demo Host – Ksar Ghilane',
      city: 'Ksar Ghilane',
      region: 'Kebili Governorate',
      introduction: 'A demonstration profile for discovering the desert oasis and surrounding landscapes.',
      meetingPoint: 'Ksar Ghilane oasis – meeting point to be confirmed',
      languages: ['Arabic', 'French'],
      specialties: ['Desert', 'Oasis', 'Nature'],
      activities: [
        'Discover the desert oasis',
        'Explore surrounding landscapes',
        'Learn about desert life',
      ],
      availability: ['Tuesday', 'Friday', 'Saturday'],
      yearsOfExperience: 5,
      price: 100,
      rating: 4.9,
      reviews: [
        HostReview(
          guestName: 'Demo Guest',
          comment: 'Beautiful desert scenery.',
          rating: 5,
        ),
        HostReview(
          guestName: 'Demo Guest',
          comment: 'A special oasis experience.',
          rating: 5,
        ),
      ],
    ),
  ];
}
