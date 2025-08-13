import '../../data/data.dart';
import '../../event.dart';

abstract class EventRepositoryInterface {

  Future<Map<String,dynamic>> getEvents(ParamsGetEvents params);

  Future<Event> getEventDetail(int idEvent);

}