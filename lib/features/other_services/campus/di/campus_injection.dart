import 'package:get_it/get_it.dart';
import 'package:santoto/features/other_services/campus/presentation/providers/campus_providers.dart';

final GetIt campusLocator = GetIt.instance;

Future<void> initCampusInjection() async {
  // Registrar el provider de Campus a nivel de feature
  if (!campusLocator.isRegistered<CampusProvider>()) {
    campusLocator.registerFactory<CampusProvider>(
      () => CampusProvider(),
    );
  }
  
  // Aquí se pueden agregar más dependencias específicas del feature de campus
  // como datasources, repositories y use cases cuando se implementen
}