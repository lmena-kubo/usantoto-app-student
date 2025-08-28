import 'package:flutter/material.dart';
import 'package:santoto/features/other_services/campus/domain/entities/campus.dart';

class CampusProvider extends ChangeNotifier {
  // Lista de campus disponibles
  final List<Campus> _campusList = [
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
  List<Campus> _filteredCampusList = [];
  
  // Getters
  List<Campus> get campusList => _campusList;
  List<Campus> get filteredCampusList => _filteredCampusList;
  
  // Constructor
  CampusProvider() {
    _filteredCampusList = List.from(_campusList);
  }
  
  // Método para filtrar campus por nombre
  void filterCampus(String query) {
    if (query.isEmpty) {
      _filteredCampusList = List.from(_campusList);
    } else {
      _filteredCampusList = _campusList
          .where((campus) =>
              campus.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }
  
  // Método para obtener un campus por su índice en la lista filtrada
  Campus getCampusByIndex(int index) {
    return _filteredCampusList[index];
  }
  
  // Método para obtener la cantidad de campus filtrados
  int get filteredCampusCount => _filteredCampusList.length;
}