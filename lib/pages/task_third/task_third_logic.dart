import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:task_list/db_task/db_task.dart';
import 'package:task_list/db_task/task_entity.dart';
import 'package:task_list/pages/task_third/task_text_field.dart';

class TaskThirdLogic extends GetxController {
  Color currentBGColor = Get.arguments;

  DBTask dbTask = Get.find();

  var notCompletedList = <TaskEntity>[].obs;
  var completedList = <TaskEntity>[].obs;

  getData() async {
    final result = await dbTask.getTaskAllData();
    notCompletedList.value = result.where((element) => element.isDone == 0).toList();
    completedList.value = result.where((element) => element.isDone == 1).toList();
  }

  addData() async {
    String name = '';
    Get.dialog(AlertDialog(
      backgroundColor: Colors.black,
      title: const Text(
        'Enter the name',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white),
      ),
      content: SizedBox(
        width: 300,
        height: 120,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: <Widget>[
            Container(
              width: 300,
              height: 50,
              child: TaskTextField(
                  value: name,
                  hintText: 'Project Name',
                  maxLength: 20,
                  textStyle: const TextStyle(color: Colors.white),
                  onChange: (v) {
                    name = v;
                  }),
            ).decorated(
                color: const Color(0xff1f1f1f),
                borderRadius: BorderRadius.circular(10)),
            const SizedBox(
              height: 20,
            ),
            SizedBox(
              height: 43,
              child: <Widget>[
                Expanded(
                    child: Container(
                  alignment: Alignment.center,
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                )
                        .decorated(
                            borderRadius: BorderRadius.circular(3),
                            gradient: const LinearGradient(
                                colors: [Color(0xff3e3e3e), Color(0xff121212)],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter))
                        .gestures(onTap: () {
                  Get.back();
                })),
                const SizedBox(
                  width: 20,
                ),
                Expanded(
                    child: Container(
                  alignment: Alignment.center,
                  child: const Text(
                    'Confirm',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                )
                        .decorated(
                            borderRadius: BorderRadius.circular(3),
                            gradient: const LinearGradient(
                                colors: [Color(0xff3e3e3e), Color(0xff121212)],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter))
                        .gestures(onTap: () async {
                  if (name.isEmpty) {
                    Fluttertoast.showToast(msg: 'Please enter the name');
                    return;
                  }
                  await dbTask.insertTask(TaskEntity(
                      id: 0,
                      createdTime: DateTime.now(),
                      name: name,
                      isDone: 0));
                  await getData();
                  Get.back();
                }))
              ].toRow(),
            )
          ].toColumn(mainAxisSize: MainAxisSize.min),
        ),
      ),
    ));
  }

  @override
  void onInit() {
    // TODO: implement onInit
    getData();
    super.onInit();
  }
}
