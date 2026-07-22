import 'package:flutter/material.dart';

class AppColors {
  //primary colors
  static const Color kBgColor = Color(0xff202326);
  static const Color kCardColor = Color(0xff2F3235);
  static const Color kWhiteColor = Color.fromARGB(255, 255, 255, 255);
  static const Color kFabColor = Color.fromARGB(255, 204, 17, 237);

  //gradiant colors

  static const int gradiantStart = 0XFF01F0FF;
  static const int gradiantEnd = 0XFF4441ED;

  static LinearGradient kPrimaryGradiant = const LinearGradient(
    colors: [Color(gradiantStart), Color(gradiantEnd)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
