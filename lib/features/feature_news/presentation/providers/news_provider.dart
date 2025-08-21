
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_news/data/data.dart';
import 'package:santoto/features/feature_news/domain/use_cases/use_case_get_detail_new.dart';
import 'package:santoto/features/feature_news/domain/use_cases/use_case_get_news.dart';

import '../../../../config/api/api_exeption.dart';
import '../../../feature_onboarding/feature_onboarding.dart';
import '../../../feature_system/data/data.dart';
import '../../domain/entities/new.dart';

class NewsProvider with ChangeNotifier {

  UseCaseGetNews useCaseGetNews;
  UseCaseGetNewDetail useCaseGetNewDetail;

  NewsProvider({required this.useCaseGetNews,required this.useCaseGetNewDetail});

  bool _isLoading = false;
  User? _userData;
  bool _isCollapsed = false;
  int totalRows = 0;
  List<New> _news = [];
  New? newSelected;
  New? _newDetail;


  New? get newDetail => _newDetail;

  set newDetail(New? value) {
    _newDetail = value;
    notifyListeners();
  }

  List<New> get news => _news;

  set news(List<New> value) {
    _news = value;
    notifyListeners();
  }

  bool get isCollapsed => _isCollapsed;

  set isCollapsed(bool value) {
    _isCollapsed = value;
    notifyListeners();
  }

  User? get userData => _userData;

  set userData(User? value) {
    _userData = value;
    notifyListeners();
  }

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  setUserData() async {
    userData = await Utils().getDataUser();
  }

  Future<void> getNewsService({
    required Function(String message) showError,
    String filter = "",int offset = 0,
    String createdAt = "",
  }) async {
    isLoading = true;
    try{
      totalRows = 0;
      ParamsPagination dataPagination = ParamsPagination(offset: offset, filter: filter);
      ParamsGetNews params = ParamsGetNews(pagination: dataPagination,createdAt: createdAt);
      Map<String,dynamic> dataRes = await useCaseGetNews(params);
      List<New> tempNews = dataRes["data"];
      totalRows = dataRes["rows"];
      news.addAll(tempNews);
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

  Future<void> getNewDetail({
    required Function(String message) showError
  }) async {
    isLoading = true;
    try{
      newDetail = await useCaseGetNewDetail(newSelected?.id??0);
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