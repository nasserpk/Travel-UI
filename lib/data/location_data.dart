class Location {
  final String imagePath;
  final String title;
  final String subtitle;
  final String city;
  final String country;
  final double rating;
  final int price;

  Location({
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.city,
    required this.country,
    required this.rating,
    required this.price,
  });
}

final List<Location> locations = [
  Location(
    imagePath: 'assets/images/fuji.jpg',
    title: 'Mount Fuji,',
    subtitle: 'Tokyo',
    city: 'Tokyo,',
    country: 'Japan',
    rating: 4.8,
    price: 150,
  ),
  Location(
    imagePath: 'assets/images/andes.png',
    title: 'Andes,',
    subtitle: 'South',
    city: 'South,',
    country: 'America',
    rating: 4.5,
    price: 230,
  ),
  // Add more locations here as needed
];
