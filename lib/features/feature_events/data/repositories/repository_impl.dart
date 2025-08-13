
import 'package:easy_localization/easy_localization.dart';
import 'package:santoto/features/feature_events/data/params/params_get_events.dart';

import '../../../../core/utils/network_info.dart';
import '../../domain/domain.dart';

class EventRepositoryImpl extends EventRepositoryInterface {

  final EventDatasourceInterface dataSource;
  final NetWorkInfo netWorkInfo;

  EventRepositoryImpl({required this.netWorkInfo,required this.dataSource});

  @override
  Future<Map<String, dynamic>> getEvents(ParamsGetEvents params) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getEvents(params);
  }

  @override
  Future<Event> getEventDetail(int idEvent) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getEventDetail(idEvent);
  }


}