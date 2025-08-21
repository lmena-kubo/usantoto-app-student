
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_directory/directory.dart';

class UseCaseCreateRequest extends UseCase<dynamic,ParamsCrateContact>{

  final DirectoryRepositoryInterface repository;

  UseCaseCreateRequest({required this.repository});

  @override
  Future call(ParamsCrateContact params) {
    return repository.createContactUser(params);
  }


}