
import 'package:santoto/features/feature_events/event.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/other_services/campus/data/mappers/campus_mapper.dart';

class EventMapper {

  static Event eventJsonToEntity(Map<String, dynamic> json) {
    return Event(
      id: json["id"]??"",
      status: json["status"]??"",
      createdAt:json["createdAt"]??"",
      name: json["name"]??"",
      image: json["image"]??"",
      address: json["address"]??"",
      button: json["button"]??"",
      description: json["description"]??"",
      eventDateFinish: json["eventDateFinish"]??"",
      eventDateInit: json["eventDateInit"]??"",
      intendedTo: json["intendedTo"]??"",
      organizer: json["organizer"]??"",
      timeFinish: json["timeFinish"]??"",
      timeInit: json["timeInit"]??"",
      url: json["url"]??"",
      campus: CampusMapper.fromMapList(json['items']),
    );
  }

  static Map<String, dynamic> paramsGetEvents(ParamsGetEvents params) {
    return {
      "filter": params.dataPagination.filter,
      "eventDateInit": params.eventDateInit,
      "eventDateFinish": params.eventDateFinish,
      "offset": params.dataPagination.offset,
      "limit": params.dataPagination.limit,
      "status": params.status,
      "fromHome":params.fromHome
    };
  }

  static List<Event> eventsJsonToEntityList(Map<String, dynamic> json) {
    return json['items'] != null
        ? List<Event>.from(
        json['items'].map((x) => eventJsonToEntity(x)))
        : [];
  }

}