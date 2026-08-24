class PointOfInterest {
  final String id;
  final String title;
  final double latitude;
  final double longitude;
  final String narrative;
  final String sensitivityTier; // 'commercial', 'historical', 'sacred'
  final List<String> themes;
  final Map<String, dynamic> audioConfig;

  const PointOfInterest({
    required this.id,
    required this.title,
    required this.latitude,
    required this.longitude,
    required this.narrative,
    required this.sensitivityTier,
    required this.themes,
    required this.audioConfig,
  });

  factory PointOfInterest.fromJson(Map<String, dynamic> json) {
    return PointOfInterest(
      id: json['id'] as String,
      title: json['title'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      narrative: json['narrative'] as String,
      sensitivityTier: json['sensitivityTier'] as String? ?? 'historical',
      themes: List<String>.from(json['themes'] ?? []),
      audioConfig: Map<String, dynamic>.from(json['audioConfig'] ?? {}),
    );
  }
}
