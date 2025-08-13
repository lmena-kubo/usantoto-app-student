
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_events/domain/domain.dart';

class UseCaseGetEvenDetail extends UseCase<dynamic,int>{

  final EventRepositoryInterface repository;

  UseCaseGetEvenDetail({required this.repository});

  @override
  Future call(int idEvent) {
    return repository.getEventDetail(idEvent);
  }


}