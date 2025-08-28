import 'package:flutter/material.dart';
import 'package:santoto/features/other_services/campus/domain/entities/service_of_campus.dart';

class ServicesOfCampusProvider extends ChangeNotifier {
  // Lista de servicios disponibles
  final List<ServiceOfCampus> _servicesList = [
    ServiceOfCampus(
      id: 1,
      name: 'Servicio de cafetería',
      location: 'Plazoleta de comidas',
      schedule: '8:00am a 6:00pm',
      iconUrl: 'assets/svg/ic_cube.svg',
      campusId: 1,
    ),
    ServiceOfCampus(
      id: 2,
      name: 'Servicios jurídicos',
      location: 'Facultad de derecho',
      schedule: '8:00am a 6:00pm',
      iconUrl: 'assets/svg/ic_notes.svg',
      campusId: 1,
    ),
    ServiceOfCampus(
      id: 3,
      name: 'Biblioteca',
      location: 'Edificio central',
      schedule: '7:00am a 8:00pm',
      iconUrl: 'assets/svg/ic_library.svg',
      campusId: 1,
    ),
    ServiceOfCampus(
      id: 4,
      name: 'Servicio médico',
      location: 'Bloque B, primer piso',
      schedule: '8:00am a 5:00pm',
      iconUrl: 'assets/svg/ic_person.svg',
      campusId: 1,
    ),
  ];
  
  // Lista filtrada para búsqueda
  List<ServiceOfCampus> _filteredServicesList = [];
  
  // ID del campus seleccionado
  int _selectedCampusId = 1; // Por defecto el primer campus
  
  // Getters
  List<ServiceOfCampus> get servicesList => _servicesList;
  List<ServiceOfCampus> get filteredServicesList => _filteredServicesList;
  int get selectedCampusId => _selectedCampusId;
  
  // Constructor
  ServicesOfCampusProvider() {
    _filteredServicesList = _getServicesByCampusId(_selectedCampusId);
  }
  
  // Método para establecer el campus seleccionado
  void setSelectedCampus(int campusId) {
    _selectedCampusId = campusId;
    _filteredServicesList = _getServicesByCampusId(campusId);
    notifyListeners();
  }
  
  // Método para obtener servicios por ID de campus
  List<ServiceOfCampus> _getServicesByCampusId(int campusId) {
    return _servicesList.where((service) => service.campusId == campusId).toList();
  }
  
  // Método para filtrar servicios por nombre
  void filterServices(String query) {
    if (query.isEmpty) {
      _filteredServicesList = _getServicesByCampusId(_selectedCampusId);
    } else {
      _filteredServicesList = _getServicesByCampusId(_selectedCampusId)
          .where((service) =>
              service.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }
  
  // Método para obtener un servicio por su índice en la lista filtrada
  ServiceOfCampus getServiceByIndex(int index) {
    return _filteredServicesList[index];
  }
  
  // Método para obtener la cantidad de servicios filtrados
  int get filteredServicesCount => _filteredServicesList.length;
}