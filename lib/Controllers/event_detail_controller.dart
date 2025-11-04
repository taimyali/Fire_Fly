import 'package:firefly/resources/export_all.dart';
import 'package:get/get.dart';

class EventDetailController extends GetxController {
  int tabIndex = 1;
  setCattIndex(int value) {
    tabIndex = value;
    update();
  }
}
