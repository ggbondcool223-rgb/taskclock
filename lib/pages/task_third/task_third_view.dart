import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import 'task_third_logic.dart';

class TaskThirdPage extends GetView<TaskThirdLogic> {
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
        title: const Text('Task list'),
        actions: [
          Container(
            width: 52,
            height: 39,
            child: <Widget>[
              const Icon(
                Icons.add,
                size: 24,
                color: Colors.white,
              )
            ].toRow(mainAxisAlignment: MainAxisAlignment.center),
          )
              .decorated(
                  color: const Color(0xff363636),
                  borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(14),
                      bottomRight: Radius.circular(14)))
              .gestures(onTap: () {
            controller.addData();
          })
        ],
      ),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: SafeArea(
            child: <Widget>[
          <Widget>[
            Expanded(
              child: Text(
                'Not completed',
                style:
                    TextStyle(fontSize: 16, color: Colors.white.withAlpha(125)),
              ),
            ),
            Expanded(
                child: Text(
              'Completed',
              style:
                  TextStyle(fontSize: 16, color: Colors.white.withAlpha(125)),
            ))
          ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
          const SizedBox(
            height: 15,
          ),
          Expanded(
              child: <Widget>[
            Expanded(child: Obx(() {
              return controller.notCompletedList.isEmpty
                  ? const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'No data',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: controller.notCompletedList.length,
                      itemBuilder: (_, index) {
                        final entity = controller.notCompletedList[index];
                        return <Widget>[
                          Image.asset('assets/icon4.png').gestures(
                              onTap: () async {
                            entity.isDone = 1;
                            await controller.dbTask.updateTask(entity);
                            await controller.getData();
                          }),
                          const SizedBox(
                            width: 10,
                          ),
                          Expanded(
                              child: Text(
                            entity.name,
                            style: const TextStyle(
                                fontSize: 16, color: Colors.white),
                          ))
                        ].toRow().marginOnly(bottom: 10);
                      });
            })),
            const SizedBox(
              width: 20,
            ),
            Expanded(child: Obx(() {
              return controller.completedList.isEmpty
                  ? const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'No data',
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: controller.completedList.length,
                      itemBuilder: (_, index) {
                        var entity = controller.completedList[index];
                        return <Widget>[
                          Image.asset('assets/icon5.png').gestures(
                              onTap: () async {
                            entity.isDone = 0;
                            await controller.dbTask.updateTask(entity);
                            await controller.getData();
                          }),
                          const SizedBox(
                            width: 10,
                          ),
                          Expanded(
                              child: Text(
                            entity.name,
                            style: TextStyle(
                                decoration: TextDecoration.lineThrough,
                                decorationColor: Colors.white.withAlpha(110),
                                decorationStyle: TextDecorationStyle.solid,
                                fontSize: 16,
                                color: Colors.white.withAlpha(110)),
                          ))
                        ].toRow().marginOnly(bottom: 10);
                      });
            }))
          ].toRow(crossAxisAlignment: CrossAxisAlignment.start))
        ].toColumn().marginSymmetric(horizontal: 40)),
      ),
    );
  }
}
