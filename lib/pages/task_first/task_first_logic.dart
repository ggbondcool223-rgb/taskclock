import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_list/db_task/db_task.dart';
import 'package:task_list/db_task/task_entity.dart';

class TaskFirstLogic extends GetxController {
  Timer? _timer;

  Color currentBGColor = Get.arguments;

  final Stopwatch _stopwatch = Stopwatch();
  var timeString = '00:00:00.0'.obs;
  var isStart = false.obs;

  DBTask dbTask = Get.find();
  var list = <StopwatchEntity>[].obs;

  void startTimer() {
    isStart.value = true;
    _stopwatch.start();
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      timeString.value = _formatTime(_stopwatch.elapsedMilliseconds);
    });
  }

  void stopTimer() {
    isStart.value = false;
    _stopwatch.stop();
    _timer?.cancel();
    _timer = null;
  }

  getData() async {
    list.value = await dbTask.getStopwatchAllData();
  }

  String _formatTime(int milliseconds) {
    int hundreds = (milliseconds / 100).truncate();
    int seconds = (hundreds / 10).truncate();
    int minutes = (seconds / 60).truncate();
    int hours = (minutes / 60).truncate();

    String hoursStr = (hours % 60).toString().padLeft(2, '0');
    String minutesStr = (minutes % 60).toString().padLeft(2, '0');
    String secondsStr = (seconds % 60).toString().padLeft(2, '0');
    String hundredsStr = (hundreds % 10).toString();

    return "$hoursStr : $minutesStr : $secondsStr.$hundredsStr";
  }

  addData() async {
    await dbTask.insertStopwatch(StopwatchEntity(
        id: 0, createdTime: DateTime.now(), recordTime: timeString.value));
    await getData();
  }

  @override
  void onInit() {
    // TODO: implement onInit
    getData();
    super.onInit();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    stopTimer();
    super.onClose();
  }
}
