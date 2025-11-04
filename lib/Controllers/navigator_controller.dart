import 'package:firefly/resources/export_all.dart';

class NavigatorController extends GetxController {
  int currentDrawer = 0;

  void setCurrentDrawer(int drawer) {
    currentDrawer = drawer;
    update();
  }

  int currentbottom = 0;
  void setCurrentBottom(int bottomindex) {
    currentbottom = bottomindex;
    update();
  }

  bool isChats = true;
  void setchats(bool value) {
    isChats = value;
    update();
  }
}
