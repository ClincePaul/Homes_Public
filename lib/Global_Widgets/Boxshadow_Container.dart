// custom_box_shadow.dart
 import 'package:flutter/material.dart';
Widget customContainerWithNeumorphism({
  required Widget child,
  double? width,
  double? height,
  double? borderRadius,
  Color? lightShadowColor,
  Color? darkShadowColor,
  double? blurRadius,
  double? spreadRadius,
  double? offsetX,
  double? offsetY,
  EdgeInsets? padding,
  Color? color,
  EdgeInsets? margin,
  Border? border, // ✅ Support full border
}) {
  return Container(
    width: width,
    height: height,
    padding: padding ?? const EdgeInsets.all(0),
    margin: margin ?? const EdgeInsets.all(0),
    decoration: BoxDecoration(
      color: color ?? Colors.grey[200],
      borderRadius: BorderRadius.circular(borderRadius ?? 5),
      boxShadow: [
        BoxShadow(
          color: lightShadowColor ?? Colors.black.withOpacity(0.2),
          offset: Offset(offsetX ?? 4, offsetY ?? 4),
          blurRadius: blurRadius ?? 8,
          spreadRadius: spreadRadius ?? 1,
        ),
        BoxShadow(
          color: darkShadowColor ?? Colors.white.withOpacity(0.9),
          offset: Offset(-(offsetX ?? 4), -(offsetY ?? 4)),
          blurRadius: blurRadius ?? 8,
          spreadRadius: spreadRadius ?? 1,
        ),
      ],
      border: border, // ✅ Apply full custom border
    ),
    child: child,
  );
}
