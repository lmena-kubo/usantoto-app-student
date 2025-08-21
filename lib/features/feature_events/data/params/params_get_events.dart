import 'package:santoto/features/feature_system/data/data.dart';

class ParamsGetEvents {
  ParamsPagination dataPagination;
  String eventDateInit;
  String eventDateFinish;
  String status;
  bool fromHome;

  ParamsGetEvents({
    required this.dataPagination,
    required this.eventDateInit,
    required this.eventDateFinish,
    required this.status,
    this.fromHome = false
  });
}