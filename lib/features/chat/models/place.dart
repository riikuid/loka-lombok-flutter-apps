class Place {
  final String name;
  final String? category;
  final String? address;
  final double? rating;
  final int? numberOfReviews;
  final double? latitude;
  final double? longitude;
  final String? webUrl;
  final String? source;
  final List<String> photos;

  const Place({
    required this.name,
    this.category,
    this.address,
    this.rating,
    this.numberOfReviews,
    this.latitude,
    this.longitude,
    this.webUrl,
    this.source,
    this.photos = const [],
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      name: json['name'] as String? ?? '',
      category: json['category'] as String?,
      address: json['address'] as String?,
      rating: (json['rating'] as num?)?.toDouble(),
      numberOfReviews: json['numberOfReviews'] as int?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      webUrl: json['webUrl'] as String?,
      source: json['source'] as String?,
      photos: (json['photos'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );
  }
}
