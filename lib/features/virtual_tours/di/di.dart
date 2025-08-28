import 'package:get_it/get_it.dart';
import 'package:santoto/features/virtual_tours/presentation/providers/virtual_tours_provider.dart';

final virtualToursLocator = GetIt.instance;

Future<void> initVirtualToursDependencies() async {
  // Providers
  virtualToursLocator.registerFactory<VirtualToursProvider>(
    () => VirtualToursProvider(),
  );
}