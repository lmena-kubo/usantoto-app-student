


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


}