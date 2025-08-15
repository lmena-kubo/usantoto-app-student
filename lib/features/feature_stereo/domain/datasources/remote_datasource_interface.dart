

import 'package:santoto/features/feature_stereo/data/data.dart';
import 'package:santoto/features/feature_stereo/domain/entities/entities.dart';

abstract class StereoDatasourceInterface {

  Future<Map<String,dynamic>> getSourcesStereo(ParamsGetSources params);

  Future<List<CampusStream>> getStreamsCampus();

  Future<SourceStereo> getDetailSource(int sourceId);

  Future<Map<String,dynamic>> getSourceByCampus(ParamsGetSources params);

}