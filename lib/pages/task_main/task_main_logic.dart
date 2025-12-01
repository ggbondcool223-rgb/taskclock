import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_list/main.dart';

class TaskMainLogic extends GetxController {

  var hmsStr = '00:00:00'.obs;
  var ymdWeekAPMStr = ''.obs;

  var isVisible = false.obs;
  var bottomPosition = (-100.0).obs;

  var bgColorStyle = 0.obs;
  var bgColor = const Color(0xff1c1c1c).obs;

  Timer? _timer;

  startTimer() {
    getDate();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      getDate();
    });
  }

  void getDate() {
    final now = DateTime.now();
    hmsStr.value = DateFormat('HH:mm:ss').format(now);
    ymdWeekAPMStr.value = DateFormat('MM/dd/yyyy EEEE a').format(now).toUpperCase();
  }

  @override
  void onInit() async {
    // TODO: implement onInit
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bgStyle = prefs.getInt('bg') ?? 0 ;
    bgColorStyle.value = bgStyle;
    bgColor.value = colorList[bgStyle];
    startTimer();
    super.onInit();
  }

}
