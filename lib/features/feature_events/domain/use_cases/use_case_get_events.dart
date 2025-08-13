
import 'package:santoto/core/use_case/use_case.dart';
import 'package:santoto/features/feature_events/data/data.dart';
import 'package:santoto/features/feature_events/domain/repositories/repository_interface.dart';

class UseCaseGetEvents extends UseCase<dynamic,ParamsGetEvents>{

  final EventRepositoryInterface repository;

  UseCaseGetEvents({required this.repository});

  @override
  Future call(ParamsGetEvents params) {
    return repository.getEvents(params);
  }

}