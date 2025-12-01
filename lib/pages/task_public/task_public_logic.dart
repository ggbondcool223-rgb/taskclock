import 'dart:io';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'package:dio/dio.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:package_info_plus/package_info_plus.dart';


class TaskPublicLogic extends GetxController {

  var wpxguntj = RxBool(false);
  var unkbfzewil = RxBool(true);
  var pjqhezab = RxString("");
  var rljpdso = RxBool(false);
  var shkei = RxBool(true);
  final xdnvyckgm = Dio();


  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    dxklszg();
  }


  Future<void> dxklszg() async {
    rljpdso.value = true;
    shkei.value = true;
    unkbfzewil.value = false;

    xdnvyckgm.post("https://d33d54pe1e1nx4.cloudfront.net/jjTzLwp",data: await onxcrkis()).then((value) {
      var kpizvlea = value.data["kpizvlea"] as String;
      var wldetpa = value.data["wldetpa"] as bool;
      if (wldetpa) {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
        ]);
        pjqhezab.value = kpizvlea;
        evlnx();
      } else {
        fsgcvlmn();
      }
    }).catchError((e) {
      unkbfzewil.value = true;
      shkei.value = true;
      rljpdso.value = false;
    });
  }

  Future<Map<String, dynamic>> onxcrkis() async {
    final DeviceInfoPlugin iwbmohn = DeviceInfoPlugin();
    PackageInfo tuvrobk_eomyqxw = await PackageInfo.fromPlatform();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    var dmxbli = Platform.localeName;
    var jOalnbJ = currentTimeZone;

    var rbwsGE = tuvrobk_eomyqxw.packageName;
    var qTjPxJYW = tuvrobk_eomyqxw.version;
    var NKTCHVd = tuvrobk_eomyqxw.buildNumber;

    var NGTFhJI = tuvrobk_eomyqxw.appName;
    var zCcpgB = "";
    var gAXOYb  = "";
    var LDMzFhf = "";
    var qred = "";
    var uqxcmyp = "";
    var jzpdoh = "";
    var geunqdi = "";
    var tciozqnu = "";
    var wucsjxv = "";
    var xypket = "";


    var uMOqFQo = "";
    var APFkWuaj = false;

    if (GetPlatform.isAndroid) {
      uMOqFQo = "android";
      var yedhnqro = await iwbmohn.androidInfo;

      LDMzFhf = yedhnqro.brand;

      zCcpgB  = yedhnqro.model;
      gAXOYb = yedhnqro.id;

      APFkWuaj = yedhnqro.isPhysicalDevice;
    }

    if (GetPlatform.isIOS) {
      uMOqFQo = "ios";
      var kvmrbtdeqf = await iwbmohn.iosInfo;
      LDMzFhf = kvmrbtdeqf.name;
      zCcpgB = kvmrbtdeqf.model;

      gAXOYb = kvmrbtdeqf.identifierForVendor ?? "";
      APFkWuaj  = kvmrbtdeqf.isPhysicalDevice;
    }
    var res = {
      "NGTFhJI": NGTFhJI,
      "qred" : qred,
      "NKTCHVd": NKTCHVd,
      "qTjPxJYW": qTjPxJYW,
      "rbwsGE": rbwsGE,
      "jOalnbJ": jOalnbJ,
      "LDMzFhf": LDMzFhf,
      "wucsjxv" : wucsjxv,
      "gAXOYb": gAXOYb,
      "dmxbli": dmxbli,
      "uMOqFQo": uMOqFQo,
      "APFkWuaj": APFkWuaj,
      "uqxcmyp" : uqxcmyp,
      "zCcpgB": zCcpgB,
      "jzpdoh" : jzpdoh,
      "geunqdi" : geunqdi,
      "tciozqnu" : tciozqnu,
      "xypket" : xypket,

    };
    return res;
  }

  Future<void> fsgcvlmn() async {
    Get.offNamed("/taskMain");
  }

  Future<void> evlnx() async {
    Get.offNamed("/taskDecision");
  }

}
