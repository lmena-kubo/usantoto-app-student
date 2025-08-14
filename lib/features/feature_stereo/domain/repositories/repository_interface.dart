
import '../../data/data.dart';
import '../entities/campus_stream.dart';

abstract class StereoRepositoryInterface {

  Future<Map<String,dynamic>> getSourcesStereo(ParamsGetSources params);

  Future<List<CampusStream>> getStreamsCampus();

}