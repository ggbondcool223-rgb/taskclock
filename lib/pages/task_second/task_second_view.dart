import 'package:flutter/material.dart';
import 'package:flutter_cupertino_datetime_picker/flutter_cupertino_datetime_picker.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../main.dart';
import 'task_second_logic.dart';

class TaskSecondPage extends GetView<TaskSecondLogic> {

  ObjectKey _key = const ObjectKey('key');


  Widget _topItem(int index) {
    final titles = ['10 minutes', '20 minutes', '30 minutes', '60 minutes'];
    return Container(
      width: 110,
      height: 44,
      alignment: Alignment.center,
      child: Text(
        titles[index],
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    )
        .decorated(
        color: const Color(0xff363636),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black, width: 6))
        .gestures(onTap: () {
      if (controller.style.value == 1) {
        return;
      }

      controller.update();
      switch (index) {
        case 0:
          controller.timeDown = 10 * 60;
          _key = const ObjectKey('key0');
          break;
        case 1:
          controller.timeDown = 20 * 60;
          _key = const ObjectKey('key1');
          break;
        case 2:
          controller.timeDown = 30 * 60;
          _key = const ObjectKey('key2');
          break;
        case 3:
          controller.timeDown = 60 * 60;
          _key = const ObjectKey('key3');
          break;
      }
      controller.currentTime = DateTime(
          DateTime
              .now()
              .year,
          DateTime
              .now()
              .month,
          DateTime
              .now()
              .day,
          0,
          controller.timeDown ~/ 60,
          0);
      controller.defaultTime = controller.timeDown;
      controller.update();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: controller.currentBGColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: <Widget>[
          Image.asset('assets/icon6.png').gestures(onTap: () {
            Get.back();
          })
        ].toRow(),
        leadingWidth: 80,
        title: const Text('Countdown'),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(child: GetBuilder<TaskSecondLogic>(builder: (_) {
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: <Widget>[
              <Widget>[
                _topItem(0),
                const SizedBox(width: 10),
                _topItem(1),
                const SizedBox(width: 10),
                _topItem(2),
                const SizedBox(width: 10),
                _topItem(3)
              ].toRow(mainAxisAlignment: MainAxisAlignment.center),
              const SizedBox(height: 20),
              Obx(() {
                return controller.style.value == 0
                    ? <Widget>[
                  const SizedBox(
                    width: double.infinity,
                    height: 300,
                  ),
                  SizedBox(
                    width: 300,
                    height: 300,
                    child:DateTimePickerWidget(
                      key: _key,
                      initDateTime: controller.currentTime,
                      onChange: (picker, value) {
                        controller.currentTime = picker;
                        controller.timeDown = picker.hour * 60 * 60 +
                            picker.minute * 60 +
                            picker.second;
                        controller.defaultTime = controller.timeDown;
                      },
                      pickerTheme: const DateTimePickerTheme(
                          cancel: null,
                          confirm: null,
                          title: null,
                          showTitle: false,
                          itemTextStyle: TextStyle(color: Colors.white),
                          backgroundColor: Colors.transparent),
                      dateFormat: 'HH:mm:ss',
                    ),
                  ),
                  Positioned(
                      bottom: 120,
                      right: 100,
                      child: Container(
                        width: 70,
                        height: 70,
                        alignment: Alignment.center,
                        child: const Text(
                          'Start',
                          style: TextStyle(
                              color: Colors.white, fontSize: 12),
                        ),
                      )
                          .decorated(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(35),
                          border: Border.all(
                              color: Colors.black, width: 10))
                          .gestures(onTap: () {
                        controller.style.value = 1;
                        controller.startTimer();
                      }))
                ].toStack(alignment: Alignment.center)
                    : <Widget>[
                  const SizedBox(
                    width: double.infinity,
                    height: 260,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 35, vertical: 16),
                    child: Obx(() {
                      return Text(
                        controller.timeStr.value,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 61,
                            fontWeight: FontWeight.bold),
                      );
                    }),
                  ).decorated(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10)),
                  Positioned(
                      bottom: 70,
                      left: 100,
                      child: Container(
                        width: 70,
                        height: 70,
                        alignment: Alignment.center,
                        child: Obx(() {
                          return Text(
                            controller.isStart.value ? 'Pause' : 'Start',
                            style: const TextStyle(
                                color: Colors.white, fontSize: 12),
                          );
                        }),
                      )
                          .decorated(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(35),
                          border: Border.all(
                              color: Colors.black, width: 10))
                          .gestures(onTap: () {
                        if (controller.isStart.value) {
                          controller.pauseTimer();
                        } else {
                          controller.startTimer();
                        }
                      })),
                  Positioned(
                      bottom: 70,
                      right: 100,
                      child: Container(
                        width: 70,
                        height: 70,
                        alignment: Alignment.center,
                        child: const Text(
                          'Stop',
                          style: TextStyle(
                              color: Colors.white, fontSize: 12),
                        ),
                      )
                          .decorated(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(35),
                          border: Border.all(
                              color: Colors.black, width: 10))
                          .gestures(onTap: () {
                        controller.stopTimer();
                        controller.style.value = 0;
                      }))
                ].toStack(alignment: Alignment.center);
              })
            ].toColumn(),
          );
        })),
      ),
    );
  }
}
