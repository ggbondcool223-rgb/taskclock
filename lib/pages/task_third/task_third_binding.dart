import 'package:get/get.dart';

import 'task_third_logic.dart';

class TaskThirdBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TaskThirdLogic());
  }
}