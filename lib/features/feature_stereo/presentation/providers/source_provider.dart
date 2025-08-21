
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:santoto/core/utils/strings_constants.dart';
import 'package:santoto/features/feature_stereo/domain/use_cases/use_case_get_source_by_campus.dart';
import '../../../../config/api/api_exeption.dart';
import '../../../feature_system/data/data.dart';
import '../../data/data.dart';
import '../../domain/domain.dart';

class SourceProvider with ChangeNotifier {

  UseCaseGetSources useCaseGetSources;
  UseCaseGetSourceDetail useCaseGetSourceDetail;
  UseCaseGetSourceByCampus useCaseGetSourceByCampus;

  SourceProvider({required this.useCaseGetSources,
  required this.useCaseGetSourceDetail,required this.useCaseGetSourceByCampus});

  bool _isLoading = false;
  List<SourceStereo> _podcast = [];
  List<SourceStereo> _programs = [];
  int totalRows = 0;
  SourceStereo? _detailSource;
  List<SourceStereo> _sourcesDetail = [];
  bool _isCollapse = false;


  bool get isCollapse => _isCollapse;

  set isCollapse(bool value) {
    _isCollapse = value;
    notifyListeners();
  }

  List<SourceStereo> get sourcesDetail => _sourcesDetail;

  set sourcesDetail(List<SourceStereo> value) {
    _sourcesDetail = value;
    notifyListeners();
  }

  SourceStereo? get detailSource => _detailSource;

  set detailSource(SourceStereo? value) {
    _detailSource = value;
    notifyListeners();
  }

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

  Future<void> getSourceDetail({
    required Function(String message) showError,
    required int idSource,
    Function? after
  }) async {
    isLoading = true;
    try{
      detailSource = await useCaseGetSourceDetail(idSource);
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

  Future<void> getSourcesByCampusService({
    required Function(String message) showError,
    String filter = "",String status = "",
    int offset = 0,String recordDate = "",
    String type = "",
    SourceStereo? sourceSelected,
    required int campusId,
    Function? after
  }) async {
    isLoading = true;
    try{
      totalRows = 0;
      ParamsPagination pagination = ParamsPagination(offset: offset, filter: filter);
      ParamsGetSources params = ParamsGetSources(pagination: pagination, recordDate: recordDate,
          type: type, status: status,campusId: campusId);
      Map<String, dynamic> dataRes = await useCaseGetSourceByCampus(params);
      totalRows = dataRes["rows"];
      List<SourceStereo> tempSources = dataRes["data"];
      if(sourceSelected!=null){
        tempSources.removeWhere((item)=>item.id == sourceSelected.id);
      }
      _setSource(type: type, sources: tempSources,fromDetail:sourceSelected!=null);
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

  _setSource({required String type,required List<SourceStereo> sources,bool fromDetail = false}){
    switch(type){
      case StringsConstants.podcast:
        fromDetail ? sourcesDetail.addAll(sources) : podcast.addAll(sources);
        break;
      case StringsConstants.program:
        fromDetail ? sourcesDetail.addAll(sources) : programs.addAll(sources);
        break;
    }
  }
}