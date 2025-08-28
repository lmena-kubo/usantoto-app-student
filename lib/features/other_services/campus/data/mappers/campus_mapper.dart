import '../../domain/entities/campus.dart';

class CampusMapper {

  static Campus fromMap(Map<String, dynamic> map) {
    return Campus(
      id: map['id'] ?? 0,
      name: map['name'] ?? '',
      address: map['address'] ?? '',
      phone: map['phone'] ?? '',
      schedule: map['schedule'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
    );
  }
   
  // Método para convertir Campus a Map
  Map<String, dynamic> toMap(Campus campus) {
    return {
      'id': campus.id,
      'name': campus.name,
      'address': campus.address,
      'phone': campus.phone,
      'schedule': campus.schedule,
      'imageUrl': campus.imageUrl,
    };
  }

  // Método para convertir una lista de Maps a una lista de Campus
  static List<Campus> fromMapList(List<Map<String, dynamic>> mapList) {
    return mapList.map((map) => fromMap(map)).toList();
  }
}