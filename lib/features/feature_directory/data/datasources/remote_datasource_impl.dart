


import 'package:santoto/features/feature_directory/data/data.dart';
import 'package:santoto/features/feature_directory/data/params/params_directories.dart';

import '../../../../config/api/api.dart';
import '../../domain/domain.dart';

class DirectoryDataSourceImpl implements DirectoryDatasourceInterface {

  @override
  Future<Map<String, dynamic>> getDirectories(ParamsDirectories params) async {
    final response = await ApiService.instance.post(
        ApiRoutes.apiGetDirectories,
        body: DirectoryMapper.paramsGetDirectories(params)
    );

    final json = response.data as Map<String, dynamic>;

    return {
      "rows":json["data"]["total"],
      "data":DirectoryMapper.directoriesJsonToEntityList(json["data"])
    };
  }

  @override
  Future<Directory> getDetailDirectory(int idDirectory) async {
    final response = await ApiService.instance.get(
       "${ApiRoutes.apiGetDetailDirectory}/$idDirectory"
    );

    final json = response.data as Map<String, dynamic>;

    return DirectoryMapper.directoryJsonToEntity(json["data"]);
  }

  @override
  Future<Map<String, dynamic>> getDependencies() async {
    final response = await ApiService.instance.get(
        ApiRoutes.apiGetDependencies
    );

    final json = response.data as Map<String, dynamic>;

    return {
      "data":DependencyMapper.dependenciesTypeJsonToEntityList(json),
    };
  }

  @override
  Future<Contact> getDataUserContact() async {
    final response = await ApiService.instance.get(
        ApiRoutes.apiGetDataContactUser
    );

    final json = response.data as Map<String, dynamic>;

    return ContactMapper.contactJsonToEntity(json["data"]);
  }

  @override
  Future<Request> createContactUser(ParamsCrateContact params) async {
    final response = await ApiService.instance.post(
        ApiRoutes.apiCreateContact,
        body: RequestMapper.paramsCreateRequest(params)
    );

    final json = response.data as Map<String, dynamic>;

    return RequestMapper.requestJsonToEntity(json["data"]);
  }


}