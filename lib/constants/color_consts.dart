import 'package:flutter/material.dart';
import 'dart:math';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

//search color before make any changes-------------------------------------******************----------------
class ColorConstants {
  static const Color scaffoldBackgroundColor = Color.fromARGB(255, 255, 255, 255);
  static const Color commonappbarcolor = Color.fromRGBO(5, 22, 94, 1);
  static const Color darkTextColor = Color(0xFF000000);
  static const Color dialogueboxcolor = Color.fromRGBO(255, 255, 255, 1);
  static const Color tileIconColor = Color(0xFF9290C3);
  static const Color darkRed = Color(0xff840808);
  static const Color appBarColor = Color(0xFF365486);
  static const Color brightOrange = Color(0xfffe4e0d);
  static const Color brightOrange2 = Color(0xffff570a);
  static const Color tintWhite = Color(0xfff6f6f7);
  static const Color blueGrey = Color(0xff384050);
  static const Color green = Color(0xff0fb328);
  static const Color ratingYellow = Color(0xffffe008);
  static const Color brightRed = Color(0xffff0000);
  static const Color successColor = Color(0xFF01dca8);
  static const Color errorColor = Color(0xFFed4c46);

  static Color getRandomColor() {
    final Random random = Random();
    return Colors.primaries[random.nextInt(Colors.primaries.length)];
  }

  Color hexToColor(String hex, BuildContext context) {
    hex = hex.trim().replaceAll("#", "");

    // Fallback immediately if empty
    if (hex.isEmpty) {
      return Colors.black87;
    }

    try {
      if (hex.length == 6) {
        hex = "FF$hex"; // Add full opacity
      } else if (hex.length != 8) {
        throw FormatException("Invalid hex color format: $hex");
      }

      return Color(int.parse(hex, radix: 16));
    } catch (e) {
     
      return Provider.of<ColorNotifier>(context, listen: false).selectedColor;
    }
  }
}
