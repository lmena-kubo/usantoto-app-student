
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:santoto/core/utils/export_utils.dart';
import 'package:santoto/features/feature_directory/data/data.dart';
import 'package:santoto/features/feature_directory/domain/domain.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/feature_onboarding/login/domain/domain.dart';

import '../../../../config/api/api_exeption.dart';
import '../../../feature_system/data/data.dart';


class DirectoryProvider with ChangeNotifier {

  UseCaseGetDirectories useCaseGetDirectories;
  UseCaseGetDetailDirectory useCaseGetDetailDirectory;
  UseCaseGetDependencies useCaseGetDependencies;
  UseCaseGetDataContact useCaseGetDataContact;
  UseCaseCreateRequest useCaseCreateRequest;

  DirectoryProvider({required this.useCaseGetDirectories,
  required this.useCaseGetDetailDirectory,required this.useCaseGetDependencies,
  required this.useCaseGetDataContact,required this.useCaseCreateRequest});

  bool _isLoading = false;
  bool _isLoadingModal = false;
  int totalRows = 0;
  List<Directory> _directories = [];
  bool _isCollapsed = false;
  User? _user;
  Directory? _detailDirectory;
  List<Dependency> _dependencies = [];
  Dependency _dependencySelect = Dependency(id: 0, name: "all".tr());
  Contact? _dataContactUser;
  Request? _request;


  bool get isLoadingModal => _isLoadingModal;

  set isLoadingModal(bool value) {
    _isLoadingModal = value;
    notifyListeners();
  }

  Request? get request => _request;

  set request(Request? value) {
    _request = value;
    notifyListeners();
  }

  Contact? get dataContactUser => _dataContactUser;

  set dataContactUser(Contact? value) {
    _dataContactUser = value;
    notifyListeners();
  }

  Dependency get dependencySelect => _dependencySelect;

  set dependencySelect(Dependency value) {
    _dependencySelect = value;
    notifyListeners();
  }

  List<Dependency> get dependencies => _dependencies;

  set dependencies(List<Dependency> value) {
    _dependencies = value;
    notifyListeners();
  }

  Directory? get detailDirectory => _detailDirectory;

  set detailDirectory(Directory? value) {
    _detailDirectory = value;
    notifyListeners();
  }

  User? get user => _user;

  set user(User? value) {
    _user = value;
    notifyListeners();
  }

  bool get isCollapsed => _isCollapsed;

  set isCollapsed(bool value) {
    _isCollapsed = value;
    notifyListeners();
  }

  List<Directory> get directories => _directories;

  set directories(List<Directory> value) {
    _directories = value;
    notifyListeners();
  }

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }


    Future<void> getDirectoriesService({
    required Function(String message) showError,
    String filter = "",String status = "",
    int offset = 0, int idDependency = 0,
    Function? after
  }) async {
    isLoading = true;
    try{
      totalRows = 0;
      ParamsPagination pagination = ParamsPagination(offset: offset, filter: filter);
      ParamsDirectories params = ParamsDirectories(pagination: pagination,status: status,
          dependencyId: idDependency);
      Map<String, dynamic> dataRes = await useCaseGetDirectories(params);
      totalRows = dataRes["rows"];
      List<Directory> directories = dataRes["data"];
      _directories.addAll(directories);
      notifyListeners();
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

  Future<void> getDetailDirectoryService({
    required Function(String message) showError,
    required int idDirectory,
  }) async {
    isLoading = true;
    try{
      detailDirectory = await useCaseGetDetailDirectory(idDirectory);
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

  Future<void> getDependenciesService({
    required Function(String message) showError,
  }) async {
    isLoadingModal = true;
    try{
      Map<String,dynamic> dataRes = await useCaseGetDependencies(NoParams());
      List<Dependency> tempDependencies = dataRes["data"];
      Dependency allItem = Dependency(id: 0, name: "all".tr());

      dependencies.add(allItem);
      dependencies.addAll(tempDependencies);
    }on DioException catch (e) {
      if (e.error is ApiException) {
        final apiError = e.error as ApiException;
        showError(apiError.message);
      }
    }catch(e){
      debugPrint("error in app $e");
      showError(e.toString());
    }finally{
      isLoadingModal = false;
    }
  }

  Future<void> getDataContactService({
    required Function(String message) showError,
    required Function after
  }) async {
    isLoading = true;
    try{
      dataContactUser = await useCaseGetDataContact(NoParams());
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
      isLoading = false;
    }
  }

  Future<void> createRequestService({
    required Function(String message) showError,
    required Function() after,
    required ParamsCrateContact params
  }) async {
    isLoading = true;
    try{
      request = await useCaseCreateRequest(params);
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
      isLoading = false;
    }
  }

  setUserData() async {
    user = await Utils().getDataUser();
  }

  Map<String,dynamic> validateFieldsRequest(ParamsCrateContact params){

    if(params.subject == ""){
      return {"success":false,"message":"enter_subject".tr()};
    }else if(params.message == ""){
      return {"success":false,"message":"enter_message".tr()};
    }

    return {"success":true};
  }

}