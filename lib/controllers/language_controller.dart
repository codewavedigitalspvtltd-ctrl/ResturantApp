import 'package:flutter/material.dart';
import 'package:foodapp/config/colors.dart';
import 'package:get/get.dart';

class LanguageController extends GetxController {
  String language = "";
  LanguageController() {
    language = appLanguage;
    update();
  }
  Future<void> changeLanguage(var param1, var param2) async {
    var locale = Locale(param1, param2);

    Get.updateLocale(locale);
    update();
  }

  int? index;
}
