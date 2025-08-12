


import 'package:flutter/material.dart';

import 'app_fonts.dart';


class TextStyles{

  static TextStyle poppins({double size = AppFonts.baseSize, Color color = Colors.black, decoration=TextDecoration.none,Color decorationColor = Colors.black,FontWeight fontWeight = AppFonts.regular}) {
    return TextStyle(
        fontSize: size,
        color: color,
        decoration: decoration,
        decorationColor: decorationColor,
        fontWeight: fontWeight,
        fontFamily: AppFonts.fontFamily
    );
  }

}