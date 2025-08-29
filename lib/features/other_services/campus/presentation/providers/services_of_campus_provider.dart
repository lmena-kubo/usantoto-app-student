import 'package:flutter/material.dart';
import '../../domain/entities/entities.dart';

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
  
  // Detalle del servicio seleccionado
  DetailService? _selectedServiceDetail;
  
  // Estado de carga para el detalle
  bool _isLoadingDetail = false;
  
  // Lista de detalles de servicios (simulando datos)
  final List<DetailService> _serviceDetailsList = [
    DetailService(
      id: 1,
      name: 'Servicio de cafetería',
      imageUrl: 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80',
      description: 'En nuestro restaurante académico encontrarás un espacio pensado para tu bienestar. Disfruta de menús balanceados, opciones vegetarianas y deliciosos snacks en un ambiente cómodo y acogedor. Nuestro equipo te ofrece bebidas calientes, jugos naturales, repostería y más, ideales para acompañar tu jornada académica.',
      schedule: 'Lunes a viernes - 8:00am a 6:00pm',
      location: 'Plazoleta de comidas',
      websiteUrl: 'https://www.santototunja.cafeteria.com.co',
      campusId: 1,
    ),
    DetailService(
      id: 2,
      name: 'Servicios jurídicos',
      imageUrl: 'https://images.unsplash.com/photo-1589829545856-d10d557cf95f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80',
      description: 'Nuestro consultorio jurídico ofrece asesoría legal gratuita a la comunidad estudiantil y externa. Contamos con estudiantes de últimos semestres y docentes especializados que brindan orientación en diferentes áreas del derecho, contribuyendo a la formación práctica y al servicio social.',
      schedule: 'Lunes a viernes - 8:00am a 6:00pm',
      location: 'Facultad de derecho',
      websiteUrl: 'https://www.santototunja.edu.co/servicios-juridicos',
      campusId: 1,
    ),
    DetailService(
      id: 3,
      name: 'Biblioteca',
      imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80',
      description: 'Nuestra biblioteca central es un espacio moderno y tecnológico diseñado para el estudio y la investigación. Cuenta con amplias salas de lectura, cubículos individuales, salas de estudio grupal, acceso a bases de datos especializadas y un extenso catálogo bibliográfico físico y digital.',
      schedule: 'Lunes a viernes - 7:00am a 8:00pm',
      location: 'Edificio central',
      websiteUrl: 'https://biblioteca.santototunja.edu.co',
      campusId: 1,
    ),
    DetailService(
      id: 4,
      name: 'Servicio médico',
      imageUrl: 'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1000&q=80',
      description: 'Nuestro servicio médico universitario brinda atención primaria en salud a toda la comunidad académica. Contamos con profesionales especializados, consultorios equipados y programas de promoción y prevención en salud para garantizar el bienestar de nuestros estudiantes y colaboradores.',
      schedule: 'Lunes a viernes - 8:00am a 5:00pm',
      location: 'Bloque B, primer piso',
      websiteUrl: 'https://www.santototunja.edu.co/servicio-medico',
      campusId: 1,
    ),
  ];
  
  // Getters
  List<ServiceOfCampus> get servicesList => _servicesList;
  List<ServiceOfCampus> get filteredServicesList => _filteredServicesList;
  int get selectedCampusId => _selectedCampusId;
  DetailService? get selectedServiceDetail => _selectedServiceDetail;
  bool get isLoadingDetail => _isLoadingDetail;
  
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
  
  // Método para obtener el detalle de un servicio por ID
  Future<void> getServiceDetail(int serviceId) async {
    _isLoadingDetail = true;
    notifyListeners();
    
    try {
      // Simular delay de red
      await Future.delayed(const Duration(milliseconds: 800));
      
      // Buscar el detalle del servicio en la lista
      final detail = _serviceDetailsList.firstWhere(
        (detail) => detail.id == serviceId,
        orElse: () => throw Exception('Servicio no encontrado'),
      );
      
      _selectedServiceDetail = detail;
    } catch (e) {
      _selectedServiceDetail = null;
      // Aquí podrías manejar el error, por ejemplo mostrando un snackbar
      debugPrint('Error al obtener detalle del servicio: $e');
    } finally {
      _isLoadingDetail = false;
      notifyListeners();
    }
  }
  
  // Método para limpiar el detalle seleccionado
  void clearServiceDetail() {
    _selectedServiceDetail = null;
    notifyListeners();
  }
  
  // Método para obtener un servicio por ID
  ServiceOfCampus? getServiceById(int serviceId) {
    try {
      return _servicesList.firstWhere((service) => service.id == serviceId);
    } catch (e) {
      return null;
    }
  }
}