import 'package:firefly/resources/export_all.dart';

class BottomAppBarModel {
  String selectedIcon, pagename, unSelectedIcon;
  BottomAppBarModel({
    required this.selectedIcon,
    required this.pagename,
    required this.unSelectedIcon,
  });
}

List<BottomAppBarModel> bottomappbaritems = [
  BottomAppBarModel(
    selectedIcon: AppAssets.event1,
    pagename: "Art Event",
    unSelectedIcon: "Lorem ipsum dolor sit amet. dolor sit amet.",
  ),
  BottomAppBarModel(
    selectedIcon: AppAssets.event2,
    pagename: "Art Event",
    unSelectedIcon: "Lorem ipsum dolor sit amet. dolor sit amet.",
  ),
  BottomAppBarModel(
    selectedIcon: AppAssets.event3,
    pagename: "Art Event",
    unSelectedIcon: "Lorem ipsum dolor sit amet. dolor sit amet.",
  ),
  BottomAppBarModel(
    selectedIcon: AppAssets.event4,
    pagename: "Art Event",
    unSelectedIcon: "Lorem ipsum dolor sit amet. dolor sit amet.",
  ),
  BottomAppBarModel(
    selectedIcon: AppAssets.event4,
    pagename: "Art Event",
    unSelectedIcon: "Lorem ipsum dolor sit amet. dolor sit amet.",
  ),
];
