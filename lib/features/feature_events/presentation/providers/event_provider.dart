

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:santoto/features/feature_events/data/data.dart';
import 'package:santoto/features/feature_events/domain/domain.dart';
import 'package:santoto/features/feature_example/data/data.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';

import '../../../../config/api/api_exeption.dart';
import '../../../feature_system/data/data.dart';

class EventProvider with ChangeNotifier {

  UseCaseGetEvenDetail useCaseGetEvenDetail;
  UseCaseGetEvents useCaseGetEvents;

  EventProvider({required this.useCaseGetEvents,
    required this.useCaseGetEvenDetail});

  bool _isLoading = false;
  List<Event> _events = [];
  Event? _detailEvent;
  int totalRows = 0;
  bool _enableTopSafeArea = false;
  bool _showFilterEvents = false;
  DateTime? _beginDateSelected;
  DateTime? _endDateSelected;


  DateTime? get beginDateSelected => _beginDateSelected;

  set beginDateSelected(DateTime? value) {
    _beginDateSelected = value;
    notifyListeners();
  }

  bool get showFilterEvents => _showFilterEvents;

  set showFilterEvents(bool value) {
    _showFilterEvents = value;
    notifyListeners();
  }

  bool get enableTopSafeArea => _enableTopSafeArea;

  set enableTopSafeArea(bool value) {
    _enableTopSafeArea = value;
    notifyListeners();
  }

  List<Event> get events => _events;

  set events(List<Event> value) {
    _events = value;
    notifyListeners();
  }

  Event? get detailEvent => _detailEvent;

  set detailEvent(Event? value) {
    _detailEvent = value;
    notifyListeners();
  }

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }


  Future<void> getEventsService({
    required Function(String message) showError,
    String filter = "",int offset = 0,
    String eventDateInit = "",
    String eventDateFinish = "",
    String status = ""
  }) async {
    isLoading = true;
    try{
      totalRows = 0;
      ParamsPagination dataPagination = ParamsPagination(offset: offset, filter: filter);
      ParamsGetEvents params = ParamsGetEvents(dataPagination: dataPagination,
          eventDateInit: eventDateInit, eventDateFinish: eventDateFinish, status: status);
     Map<String,dynamic> dataRes = await useCaseGetEvents(params);
     List<Event> tempEvents = dataRes["data"];
     totalRows = dataRes["rows"];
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

  Future<void> getDetailEventService({
    required Function(String message) showError,
    required int idEvent
  }) async {
    isLoading = true;
    try{
      detailEvent = await useCaseGetEvenDetail(idEvent);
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

  DateTime? get endDateSelected => _endDateSelected;

  set endDateSelected(DateTime? value) {
    _endDateSelected = value;
    notifyListeners();
  }
}