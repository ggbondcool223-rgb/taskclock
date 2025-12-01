import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:task_list/main.dart';

import 'task_main_logic.dart';

class TaskMainPage extends GetView<TaskMainLogic> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        backgroundColor: controller.bgColor.value,
        body: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: SafeArea(
            bottom: false,
              child: <Widget>[
                const SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                ),
                <Widget>[
                  Align(
                      alignment: Alignment.topLeft,
                      child: <Widget>[
                        Image.asset('assets/icon0.png')
                            .marginOnly(right: 10)
                            .gestures(onTap: () {
                          Get.toNamed('/taskFirst',arguments: controller.bgColor.value);
                        }),
                        Image.asset('assets/icon1.png')
                            .marginOnly(right: 10)
                            .gestures(onTap: () {
                          Get.toNamed('/taskSecond',arguments: controller.bgColor.value);
                        }),
                        Image.asset('assets/icon2.png')
                            .marginOnly(right: 10)
                            .gestures(onTap: () {
                          Get.toNamed('/taskThird',arguments: controller.bgColor.value);
                        }),
                        Image.asset('assets/icon3.png')
                            .marginOnly(right: 10)
                            .gestures(onTap: () {
                          controller.isVisible.value =
                          !controller.isVisible.value;
                          controller.bottomPosition.value =
                          controller.isVisible.value ? 0 : -100.0;
                        }),
                      ].toRow().marginOnly(left: 50)),
                  Obx(() {
                    return Text(
                      controller.hmsStr.value,
                      style: const TextStyle(
                          height: 0.8,
                          fontSize: 146,
                          fontFamily: kTickingFamily,
                          color: Colors.white),
                    );
                  }),
                  Obx(() {
                    return Text(
                      controller.ymdWeekAPMStr.value,
                      style: const TextStyle(
                          height: 0.8,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ).marginOnly(bottom: 50);
                  })
                ].toColumn(mainAxisAlignment: MainAxisAlignment.spaceBetween),
                Obx(() {
                  return Positioned(
                    left: 0,
                    right: 0,
                    bottom: controller.bottomPosition.value,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      width: double.infinity,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.black.withAlpha(50),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      curve: Curves.easeInOut,
                      child: <Widget>[
                        const SizedBox(
                          width: double.infinity,
                          height: double.infinity,
                        ),
                        SizedBox(
                          height: 44,
                          child: GridView.builder(
                            scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemCount: colorList.length,
                              gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1, mainAxisSpacing: 27),
                              itemBuilder: (_, index) {
                                return Obx(() {
                                  return Container(
                                    decoration: BoxDecoration(
                                        border: controller.bgColorStyle.value ==
                                            index
                                            ? Border.all(
                                            width: 2,
                                            color: const Color(0xffbcbcbc))
                                            : null,
                                        color: colorList[index],
                                        borderRadius: BorderRadius.circular(
                                            22)),
                                  ).gestures(onTap: () async {
                                    controller.bgColorStyle.value = index;
                                    controller.bgColor.value = colorList[index];
                                    final SharedPreferences prefs = await SharedPreferences.getInstance();
                                    await prefs.setInt('bg', index);
                                  });
                                });
                              }),
                        ),
                        Positioned(
                            top: 10,
                            right: 20,
                            child: const Icon(
                              Icons.close,
                              size: 20,
                              color: Color(0xffbebebe),
                            ).gestures(onTap: () {
                              controller.isVisible.value =
                              !controller.isVisible.value;
                              controller.bottomPosition.value =
                              controller.isVisible.value ? 0 : -100.0;
                            }))
                      ].toStack(alignment: Alignment.center),
                    ),
                  );
                })
              ].toStack()),
        ),
      );
    });
  }
}
