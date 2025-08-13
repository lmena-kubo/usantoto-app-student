
import 'package:santoto/features/feature_events/data/mappers/event_mapper.dart';
import 'package:santoto/features/feature_events/data/params/params_get_events.dart';

import '../../../../config/api/api.dart';
import '../../domain/domain.dart';

class EventDataSourceImpl implements EventDatasourceInterface {

  @override
  Future<Map<String, dynamic>> getEvents(ParamsGetEvents params) async {
    final response = await ApiService.instance.post(
        ApiRoutes.apiGetEvents,
        body: EventMapper.paramsGetEvents(params)
    );

    final json = response.data as Map<String, dynamic>;

    return {
      "rows":json["data"]["total"],
      "data":EventMapper.eventsJsonToEntityList(json["data"])
    };
  }

  @override
  Future<Event> getEventDetail(int idEvent) async {
    final response = await ApiService.instance.get(
        "${ApiRoutes.apiGetDetailEvent}/$idEvent"
    );

    final json = response.data as Map<String, dynamic>;

    return EventMapper.eventJsonToEntity(json["data"]);
  }

}