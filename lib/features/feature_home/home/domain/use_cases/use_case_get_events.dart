
import 'package:santoto/core/use_case/use_case.dart';
import 'package:santoto/features/feature_events/data/data.dart';
import 'package:santoto/features/feature_home/feature_home.dart';

class UseCaseGetEventsHome extends UseCase<dynamic,ParamsGetEvents>{

  final HomeRepositoryInterface repository;

  UseCaseGetEventsHome({required this.repository});

  @override
  Future call(ParamsGetEvents params) {
    return repository.getEvents(params);
  }


}