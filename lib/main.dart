import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_list/db_task/db_task.dart';
import 'package:task_list/pages/task_first/task_first_binding.dart';
import 'package:task_list/pages/task_first/task_first_view.dart';
import 'package:task_list/pages/task_main/task_main_binding.dart';
import 'package:task_list/pages/task_main/task_main_view.dart';
import 'package:task_list/pages/task_public/task_public_binding.dart';
import 'package:task_list/pages/task_public/task_public_view.dart';
import 'package:task_list/pages/task_second/task_second_binding.dart';
import 'package:task_list/pages/task_second/task_second_decision.dart';
import 'package:task_list/pages/task_second/task_second_view.dart';
import 'package:task_list/pages/task_third/task_third_binding.dart';
import 'package:task_list/pages/task_third/task_third_view.dart';

Color primaryColor = Colors.white;
Color bgColor = const Color(0xff1c1c1c);

const String kTickingFamily = 'Ticking';

List<Color> colorList = const [
  Color(0xff1c1c1c),
  Color(0xff4d0000),
  Color(0xff001250),
  Color(0xff300053),
  Color(0xff094b00),
  Color(0xff332500),
];

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final bg = prefs.getInt('bg') ;
  if (bg == null) {
    await prefs.setInt('bg', 0);
  }
  await Get.putAsync(() => DBTask().init());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: TaskClock,
      initialRoute: '/',
      theme: ThemeData(
          useMaterial3: true,
          primaryColor: primaryColor,
          scaffoldBackgroundColor: bgColor,
          colorScheme: ColorScheme.light(
            primary: primaryColor,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            foregroundColor: Colors.white,
            centerTitle: true,
            titleTextStyle: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 20,
            ),
          )),
    );
  }
}
List<GetPage<dynamic>> TaskClock = [
  GetPage(name: '/', page: () => TaskPublicView(), binding: TaskPublicBinding()),
  GetPage(name: '/taskMain', page: () => TaskMainPage(), binding: TaskMainBinding()),
  GetPage(name: '/taskFirst', page: () => TaskFirstPage(), binding: TaskFirstBinding()),
  GetPage(name: '/taskSecond', page: () => TaskSecondPage(), binding: TaskSecondBinding()),
  GetPage(name: '/taskDecision', page: () => TaskSecondDecision()),
  GetPage(name: '/taskThird', page: () => TaskThirdPage(), binding: TaskThirdBinding()),
];