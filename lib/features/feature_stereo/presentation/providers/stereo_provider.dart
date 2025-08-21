


import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/feature_stereo/data/data.dart';
import 'package:santoto/features/feature_stereo/domain/use_cases/use_case_get_campus_stream.dart';
import 'package:santoto/features/feature_system/data/data.dart';

import '../../../../config/api/api_exeption.dart';
import '../../domain/domain.dart';
import '../../domain/use_cases/use_case_get_source_by_campus.dart' show UseCaseGetSourceByCampus;

class StereoProvider with ChangeNotifier {

  UseCaseGetSources useCaseGetSources;
  UseCaseGetCampusStream useCaseGetCampusStream;
  UseCaseGetSourceByCampus useCaseGetSourceByCampus;

  StereoProvider({required this.useCaseGetSources, required this.useCaseGetCampusStream,
  required this.useCaseGetSourceByCampus});

  final secureStorage = SecureStorage();
  bool _isLoading = false;
  List<SourceStereo> _podcasts = [];
  List<SourceStereo> _programs = [];
  int totalRows = 0;
  bool _onAirStereo = false;
  List<CampusStream> _streamCampus = [];
  User? _userData;
  CampusStream? _campusStreamSelected;


  CampusStream? get campusStreamSelected => _campusStreamSelected;

  set campusStreamSelected(CampusStream? value) {
    _campusStreamSelected = value;
    notifyListeners();
  }

  User? get userData => _userData;

  set userData(User? value) {
    _userData = value;
    notifyListeners();
  }

  List<CampusStream> get streamCampus => _streamCampus;

  set streamCampus(List<CampusStream> value) {
    _streamCampus = value;
    notifyListeners();
  }

  bool get onAirStereo => _onAirStereo;

  set onAirStereo(bool value) {
    _onAirStereo = value;
    notifyListeners();
  }

  List<SourceStereo> get programs => _programs;

  set programs(List<SourceStereo> value) {
    _programs = value;
    notifyListeners();
  }

  List<SourceStereo> get podcasts => _podcasts;

  set podcasts(List<SourceStereo> value) {
    _podcasts = value;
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
      _filterSourceByType(sources: tempSources);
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
      _filterSourceByType(sources: tempSources);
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

  Future<void> getStreamsCampusService({
    required Function(String message) showError,
    required Function after
  }) async {
    isLoading = true;
    try{
      await _setUserData();
      List<CampusStream> tempStreamCampus = await useCaseGetCampusStream(NoParams());
      streamCampus = _getCampusActive(campusStream: tempStreamCampus);
      _autoSelectMyCampusStream();
      after();
    }on DioException catch (e) {
      if (e.error is ApiException) {
        final apiError = e.error as ApiException;
        showError(apiError.message);
      }
    }catch(e){
      debugPrint("error in app $e");
      showError(e.toString());
    }finally{
     // isLoading = false;
    }
  }

  _setUserData() async {
    String userSave = await secureStorage.readDataUser();
    if(userSave != ""){
      var json = jsonDecode(userSave);
      userData = UserMapper.userJsonToEntity(json);
    }
  }

  _filterSourceByType({required List<SourceStereo> sources}){
    for(final source in sources){
      switch(source.type){
        case "podcast":
          _podcasts.add(source);
          break;
        case "program":
          _programs.add(source);
          break;
      }
    }
    notifyListeners();
  }

  List<CampusStream> _getCampusActive({required List<CampusStream> campusStream}){
    List<CampusStream> tempCampus = campusStream.where((campus)=>campus.isLive).toList();
    //Elimina elementos duplicados por el campus
    final List<CampusStream> results = [];
    for (var item in tempCampus) {
      final campusId = item.campus?.id;
      if (results.indexWhere((element)=>element.campus?.id == campusId) <0) {
        results.add(item);
      }
    }
    return results;
  }

  _autoSelectMyCampusStream(){
    int indexFound = _streamCampus.indexWhere((campus)=>campus.campus?.id == _userData?.campus?.id);
    if(indexFound >= 0){
      campusStreamSelected = _streamCampus[indexFound];
    }
  }

  onSelectCampus(String nameCampus){
    if(nameCampus == "")return;
    campusStreamSelected = _streamCampus.firstWhere((item)=>item.campus?.name == nameCampus);
  }


}