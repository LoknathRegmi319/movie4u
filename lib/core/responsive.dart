import 'package:flutter/material.dart';

class R {
  static late double _width;
  static late double _height;

  static void init(BuildContext context) {
    _width = MediaQuery.of(context).size.width;
    _height = MediaQuery.of(context).size.height;
  }

  static double w(double percent) => _width * percent / 100;
  static double h(double percent) => _height * percent / 100;
  static double sp(double size) => size * (_width / 375);
}
