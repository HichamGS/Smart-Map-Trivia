class Destination {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final int gasMilesRequired;
  final bool isUnlocked;
  final String? imageUrl;

  Destination({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.gasMilesRequired,
    this.isUnlocked = false,
    this.imageUrl,
  });

  Destination copyWith({
    String? id,
    String? name,
    double? latitude,
    double? longitude,
    int? gasMilesRequired,
    bool? isUnlocked,
    String? imageUrl,
  }) {
    return Destination(
      id: id ?? this.id,
      name: name ?? this.name,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      gasMilesRequired: gasMilesRequired ?? this.gasMilesRequired,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
