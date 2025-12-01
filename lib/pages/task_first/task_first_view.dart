import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:task_list/main.dart';

import 'task_first_logic.dart';

class TaskFirstPage extends GetView<TaskFirstLogic> {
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
        title: const Text('Stopwatch'),
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            child: Obx(() {
              return Text(
                controller.timeString.value,
                style: const TextStyle(
                    fontSize: 97,
                    height: 0.8,
                    color: Colors.white,
                    fontFamily: kTickingFamily),
              ).marginOnly(top: 10);
            }),
          ).decorated(
              color: Colors.black, borderRadius: BorderRadius.circular(22)),
          const SizedBox(
            height: 10,
          ),
          Expanded(
              child: <Widget>[
            Container(
              width: 70,
              height: 70,
              alignment: Alignment.center,
              child: const Text(
                'Record',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            )
                .decorated(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(35),
                    border: Border.all(color: Colors.black, width: 10))
                .gestures(onTap: () {
                  controller.addData();
            }),
            const SizedBox(
              width: 20,
            ),
            Expanded(
                child: <Widget>[
              <Widget>[
                const Text(
                  'Number of records',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                const Text(
                  'Record the time',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                )
              ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
              Expanded(child: Obx(() {
                return controller.list.isEmpty
                    ? const Center(
                        child: Text(
                          'No record',
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: controller.list.length,
                        itemBuilder: (_, index) {
                          final entity = controller.list[index];
                          return <Widget>[
                            Text(
                              'The ${index + 1} time',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(
                              entity.recordTime,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                          ].toRow(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween);
                        });
              }))
            ].toColumn()),
            const SizedBox(
              width: 20,
            ),
            Container(
              width: 70,
              height: 70,
              alignment: Alignment.center,
              child: Obx(() {
                return Text(
                  controller.isStart.value ? 'Stop' : 'Start',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                );
              }),
            )
                .decorated(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(35),
                    border: Border.all(color: Colors.black, width: 10))
                .gestures(onTap: () {
              if (controller.isStart.value) {
                controller.stopTimer();
              } else {
                controller.startTimer();
              }
            }),
          ].toRow())
        ].toColumn()),
      ),
    );
  }
}
