import 'package:get/get.dart';

import 'task_public_logic.dart';

class TaskPublicBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(
      TaskPublicLogic(),
      permanent: true,
    );
  }
}
