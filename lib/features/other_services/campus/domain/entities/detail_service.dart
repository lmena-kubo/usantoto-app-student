class DetailService {
  final int id;
  final String name;
  final String imageUrl;
  final String description;
  final String schedule;
  final String location;
  final String websiteUrl;
  final int campusId;

  const DetailService({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.description,
    required this.schedule,
    required this.location,
    required this.websiteUrl,
    required this.campusId,
  });

  DetailService copyWith({
    int? id,
    String? name,
    String? imageUrl,
    String? description,
    String? schedule,
    String? location,
    String? websiteUrl,
    int? campusId,
  }) {
    return DetailService(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      schedule: schedule ?? this.schedule,
      location: location ?? this.location,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      campusId: campusId ?? this.campusId,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DetailService &&
        other.id == id &&
        other.name == name &&
        other.imageUrl == imageUrl &&
        other.description == description &&
        other.schedule == schedule &&
        other.location == location &&
        other.websiteUrl == websiteUrl &&
        other.campusId == campusId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        imageUrl.hashCode ^
        description.hashCode ^
        schedule.hashCode ^
        location.hashCode ^
        websiteUrl.hashCode ^
        campusId.hashCode;
  }

  @override
  String toString() {
    return 'DetailService(id: $id, name: $name, imageUrl: $imageUrl, description: $description, schedule: $schedule, location: $location, websiteUrl: $websiteUrl, campusId: $campusId)';
  }
}