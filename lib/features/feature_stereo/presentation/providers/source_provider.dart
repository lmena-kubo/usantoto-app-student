
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import '../../../../config/api/api_exeption.dart';
import '../../../feature_system/data/data.dart';
import '../../data/data.dart';
import '../../domain/domain.dart';

class SourceProvider with ChangeNotifier {

  UseCaseGetSources useCaseGetSources;

  SourceProvider({required this.useCaseGetSources});

  bool _isLoading = false;
  List<SourceStereo> _podcast = [];
  List<SourceStereo> _programs = [];
  int totalRows = 0;


  List<SourceStereo> get programs => _programs;

  set programs(List<SourceStereo> value) {
    _programs = value;
    notifyListeners();
  }

  List<SourceStereo> get podcast => _podcast;

  set podcast(List<SourceStereo> value) {
    _podcast = value;
    notifyListeners();
  }

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> getSourcesStereoService({
    required Function(String message) showError,
    String filter = "",String status = "",
    int offset = 0,String recordDate = "",
    String type = "",
    Function? after
  }) async {
    isLoading = true;
    try{
      totalRows = 0;
      ParamsPagination pagination = ParamsPagination(offset: offset, filter: filter);
      ParamsGetSources params = ParamsGetSources(pagination: pagination, recordDate: recordDate,
          type: type, status: status);
      Map<String, dynamic> dataRes = await useCaseGetSources(params);
      totalRows = dataRes["rows"];
      List<SourceStereo> tempSources = dataRes["data"];
      _setSource(type: type, sources: tempSources);
      if(after!=null)after();
    }on DioException catch (e) {
      if (e.error is ApiException) {
        final apiError = e.error as ApiException;
        showError(apiError.message);
      }
    }catch(e){
      debugPrint("error in app $e");
      showError(e.toString());
    }finally{
      isLoading = false;
    }
  }

  _setSource({required String type,required List<SourceStereo> sources}){
    switch(type){
      case "podcast":
        podcast.addAll(sources);
        break;
      case "program":
        programs.addAll(sources);
        break;
    }
  }
}