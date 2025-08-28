import 'package:flutter/material.dart';
import 'package:santoto/features/other_services/campus/domain/entities/campus.dart';

class VirtualToursProvider extends ChangeNotifier {
  // Lista de recorridos virtuales disponibles (usando la entidad Campus)
  final List<Campus> _toursList = [
    Campus(
      id: 1,
      name: 'Santoto Tunja',
      address: 'Tunja #No 56 -67',
      phone: '(608) 7440404',
      schedule: '8:00am a 6:00pm',
      imageUrl: 'https://www.santototunja.edu.co/images/layerslider/Sedes_Seccionales/Santoto_Tunja.png',
    ),
    Campus(
      id: 2,
      name: 'Santoto Bogotá',
      address: 'Cra4. #123-A',
      phone: '(608) 7440404',
      schedule: '8:00am a 6:00pm',
      imageUrl: 'https://www.santototunja.edu.co/images/layerslider/Sedes_Seccionales/Santoto_Bogota.png',
    ),
    Campus(
      id: 3,
      name: 'Santoto Bucaramanga',
      address: 'Cra 15 # 42-85',
      phone: '(608) 7440404',
      schedule: '8:00am a 6:00pm',
      imageUrl: 'https://www.santototunja.edu.co/images/layerslider/Sedes_Seccionales/Santoto_Bucaramanga.png',
    ),
  ];
  
  // Lista filtrada para búsqueda
  List<Campus> _filteredToursList = [];
  
  // Getters
  List<Campus> get toursList => _toursList;
  List<Campus> get filteredToursList => _filteredToursList;
  int get filteredToursCount => _filteredToursList.length;
  
  // Constructor
  VirtualToursProvider() {
    _filteredToursList = List.from(_toursList);
  }
  
  // Método para filtrar recorridos virtuales por nombre
  void filterTours(String query) {
    if (query.isEmpty) {
      _filteredToursList = List.from(_toursList);
    } else {
      _filteredToursList = _toursList
          .where((tour) =>
              tour.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }
  
  // Método para obtener un recorrido virtual por índice
  Campus getTourByIndex(int index) {
    return _filteredToursList[index];
  }
}