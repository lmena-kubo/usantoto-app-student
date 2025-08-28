class Campus {
  final int id;
  final String name;
  final String address;
  final String phone;
  final String schedule;
  final String imageUrl;

  const Campus({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.schedule,
    required this.imageUrl,
  });

  Campus copyWith({
    String? name,
    String? address,
    String? phone,
    String? schedule,
    String? imageUrl,
  }) {
    return Campus(
      id:  id,
      name: name ?? this.name,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      schedule: schedule ?? this.schedule,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}