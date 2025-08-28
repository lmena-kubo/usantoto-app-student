class ServiceOfCampus {
  final int id;
  final String name;
  final String location;
  final String schedule;
  final String iconUrl;
  final int campusId;

  const ServiceOfCampus({
    required this.id,
    required this.name,
    required this.location,
    required this.schedule,
    required this.iconUrl,
    required this.campusId,
  });

  ServiceOfCampus copyWith({
    String? name,
    String? location,
    String? schedule,
    String? iconUrl,
    int? campusId,
  }) {
    return ServiceOfCampus(
      id: id,
      name: name ?? this.name,
      location: location ?? this.location,
      schedule: schedule ?? this.schedule,
      iconUrl: iconUrl ?? this.iconUrl,
      campusId: campusId ?? this.campusId,
    );
  }
}