class KebabPlace {
  final String id;
  final String name;
  final double rating;
  final bool studentDiscount;
  final double lat;
  final double lng;

  KebabPlace({
    required this.id,
    required this.name,
    required this.rating,
    required this.studentDiscount,
    required this.lat,
    required this.lng,
  });

  factory KebabPlace.fromJson(Map<String, dynamic> json, String id) {
    return KebabPlace(
      id: id,
      name: json['name'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      studentDiscount: json['studentDiscount'] ?? false,
      lat: (json['lat'] ?? 0.0).toDouble(),
      lng: (json['lng'] ?? 0.0).toDouble(),
    );
  }
}