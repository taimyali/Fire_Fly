import 'package:firefly/resources/export_all.dart';

class EventsModel {
  String image, eventname, description;
  EventsModel({
    required this.image,
    required this.eventname,
    required this.description,
  });
}

List<EventsModel> eventlist = [
  EventsModel(
    image: AppAssets.event1,
    eventname: "Art Event",
    description: "Lorem ipsum dolor sit amet. dolor sit amet.",
  ),
  EventsModel(
    image: AppAssets.event2,
    eventname: "Art Event",
    description: "Lorem ipsum dolor sit amet. dolor sit amet.",
  ),
  EventsModel(
    image: AppAssets.event3,
    eventname: "Art Event",
    description: "Lorem ipsum dolor sit amet. dolor sit amet.",
  ),
  EventsModel(
    image: AppAssets.event4,
    eventname: "Art Event",
    description: "Lorem ipsum dolor sit amet. dolor sit amet.",
  ),
];
