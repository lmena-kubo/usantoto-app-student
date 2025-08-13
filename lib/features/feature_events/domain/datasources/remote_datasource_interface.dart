

import 'package:santoto/features/feature_events/data/data.dart';
import 'package:santoto/features/feature_events/domain/entities/entities.dart';


abstract class EventDatasourceInterface {

  Future<Map<String,dynamic>> getEvents(ParamsGetEvents params);

  Future<Event> getEventDetail(int idEvent);

}