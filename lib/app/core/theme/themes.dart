import 'package:flutter/material.dart';
import '../values/colors.dart';

class Themes {
  static final light = ThemeData(
    useMaterial3: false,
    primaryColor: blue,
    brightness: Brightness.light,
  );

  static final dark = ThemeData(
    useMaterial3: false,
    primaryColor: yellow,
    brightness: Brightness.dark,
  );
}