import 'package:get_it/get_it.dart';
import 'package:santoto/features/other_services/campus/presentation/providers/campus_providers.dart';
import 'package:santoto/features/other_services/campus/presentation/providers/services_of_campus_provider.dart';

final GetIt campusLocator = GetIt.instance;

Future<void> initCampusInjection() async {
  // Registrar el provider de Campus a nivel de feature
  if (!campusLocator.isRegistered<CampusProvider>()) {
    campusLocator.registerFactory<CampusProvider>(
      () => CampusProvider(),
    );
  }
  
  // Registrar el provider de Servicios de Campus
  if (!campusLocator.isRegistered<ServicesOfCampusProvider>()) {
    campusLocator.registerFactory<ServicesOfCampusProvider>(
      () => ServicesOfCampusProvider(),
    );
  }
  
  // Aquí se pueden agregar más dependencias específicas del feature de campus
  // como datasources, repositories y use cases cuando se implementen
}