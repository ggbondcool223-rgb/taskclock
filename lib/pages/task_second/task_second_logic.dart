import 'dart:async';

import 'package:get/get.dart';
import 'package:flutter/material.dart';

class TaskSecondLogic extends GetxController {
  Color currentBGColor = Get.arguments;

  var style = 0.obs;
  int defaultTime = 10 * 60;
  int timeDown = 10 * 60;
  var currentTime = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day, 0, 10, 0);
  var isStart = false.obs;

  Timer? _timer;

  var timeStr = '00:00:00'.obs;

  void startTimer() {
    getDate();
    isStart.value = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      timeDown--;
      getDate();
      if (timeDown <= 0) {
        stopTimer();
      }
    });
  }

  void pauseTimer() {
    isStart.value = false;
    _timer?.cancel();
  }

  void stopTimer() {
    isStart.value = false;
    timeDown = defaultTime;
    _timer?.cancel();
    _timer = null;
  }

  void getDate() {
    final hours = timeDown ~/ 3600;
    final minutes = timeDown % 3600 ~/ 60;
    final seconds = timeDown % 60;
    timeStr.value =
        '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void onClose() {
    // TODO: implement onClose
    stopTimer();
    super.onClose();
  }
}
