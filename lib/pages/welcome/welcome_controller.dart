import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class WelcomeController extends GetxController {
  bool isVisible = false;
  List<String> image = [
    "assets/images/car_2.png",
    "assets/images/car_3.png",
    "assets/images/car_4.png",
  ];
  List<String> textHeader = [
    "Save your time, get a easy ride",
    "Book your ride easily!",
    "Don't regret , book your cab on MyCab",
  ];
  int pageCount = 0;
  PageController page = PageController(initialPage: 0);

  void pageCountChange(int i) {
    pageCount = i;
    update();
    if (pageCount == 2) {
      Timer(Duration(seconds: 3), () {
        isVisible = true;
        update();
      });
    }
  }
}
