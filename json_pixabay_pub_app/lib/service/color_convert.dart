import 'package:flutter/material.dart';

class ColorConvert {
  Color parseColor(String colorString) {
    Color baseColor = Colors.white;

    switch (colorString) {
      case "Colors:amber": // json에서 받을 텍스트
        baseColor = Colors.amber;
      case "Colors:lightGreen":
        baseColor = Colors.lightGreen;
      case "Colors:yellow":
        baseColor = Colors.yellow;
      default:
        baseColor = Colors.black;
    }
    return baseColor;
  }
}
