
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_events/data/data.dart';
import 'package:santoto/features/feature_events/domain/domain.dart';
import 'package:santoto/features/feature_home/feature_home.dart';
import 'package:santoto/features/feature_news/domain/domain.dart';
import 'package:santoto/features/feature_onboarding/login/data/mappers/mappers.dart';
import 'package:santoto/features/feature_onboarding/login/domain/entities/entities.dart';

import '../../../../../config/api/api_exeption.dart';
import '../../../../feature_news/data/data.dart';
import '../../../../feature_system/data/params/params_pagination.dart';

class HomeProvider with ChangeNotifier{

  UseCaseGetNewsHome useCaseGetNews;
  UseCaseGetEventsHome useCaseGetEvents;

  HomeProvider({required this.useCaseGetNews,
  required this.useCaseGetEvents});
  final secureStorage = SecureStorage();


  User? _userData;
  List<New> _news = [];
  List<Event> _events = [];
  bool _isLoading = false;
  int _currentPageNews= 0;
  int _currentPageOptions = 0;


  int get currentPageOptions => _currentPageOptions;

  set currentPageOptions(int value) {
    _currentPageOptions = value;
    notifyListeners();
  }

  int get currentPageNews => _currentPageNews;

  set currentPageNews(int value) {
    _currentPageNews = value;
    notifyListeners();
  }

  List<Event> get events => _events;

  set events(List<Event> value) {
    _events = value;
    notifyListeners();
  }

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  List<New> get news => _news;

  set news(List<New> value) {
    _news = value;
    notifyListeners();
  }

  User? get userData => _userData;

  set userData(User? value) {
    _userData = value;
    notifyListeners();
  }

  List<Map<String,dynamic>> options = [
    {"image":"ic_schedule.svg","title":"directory"},
    {"image":"ic_library.svg","title":"cray"},
    {"image":"ic_cube.svg","title":"virtual_tracks"},
    {"image":"ic_persons.svg","title":"my_campus"},
  ];

  setUserData()async {
    String dataUser = await secureStorage.readDataUser();
    if(dataUser != ""){
      final json = jsonDecode(dataUser);
      userData = UserMapper.userJsonToEntity(json);
    }
  }

  Future<void> getNewsService({
    required Function(String message) showError,
    String filter = "",int offset = 0,
    String createdAt = "",
    required Function after
  }) async {
    isLoading = true;
    try{
      ParamsPagination dataPagination = ParamsPagination(offset: offset, filter: filter,limit: 10);
      ParamsGetNews params = ParamsGetNews(pagination: dataPagination,createdAt: createdAt);
      Map<String,dynamic> dataRes = await useCaseGetNews(params);
      List<New> tempNews = dataRes["data"];
      news.addAll(tempNews);
      notifyListeners();
      after();
    }on DioException catch (e) {
      if (e.error is ApiException) {
        final apiError = e.error as ApiException;
        isLoading = false;
        showError(apiError.message);
      }
    }catch(e){
      debugPrint("error in app $e");
      showError(e.toString());
      isLoading = false;
    }
  }

  Future<void> getEventsService({
    required Function(String message) showError,
    String filter = "",int offset = 0,
    String eventDateInit = "",
    String eventDateFinish = "",
    String status = ""
  }) async {
    try{
      ParamsPagination dataPagination = ParamsPagination(offset: offset, filter: filter,limit: 10);
      ParamsGetEvents params = ParamsGetEvents(dataPagination: dataPagination,fromHome: true,
          eventDateInit: eventDateInit,eventDateFinish: eventDateFinish,status: status);
      Map<String,dynamic> dataRes = await useCaseGetEvents(params);
      List<Event> tempEvents = dataRes["data"];
      events.addAll(tempEvents);
      notifyListeners();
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

}