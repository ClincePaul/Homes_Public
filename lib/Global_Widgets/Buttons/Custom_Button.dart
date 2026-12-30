// import 'package:flutter/material.dart';

// class CustomButton extends StatelessWidget {
//   final VoidCallback onPressed;
//   final String? text;
//   final Widget? widget;
//   final double fontSize;
//   final FontWeight? fontWeight;
//   final Size? buttonSize;
//   final EdgeInsetsGeometry padding;
//   final Color backgroundColor;
//   final Color textColor;
//   final double elevation;
//   final OutlinedBorder shape;
//   final IconData? icon;
//   final Color? iconcolor;
//   final Color? borderColor;
//   final double? borderWidth;
//   final double? iconSize;
//   final double? height;
//   final IconData? prefixicon;
//   final bool showVertically; // 👈 New parameter

//   const CustomButton({
//     super.key,
//     required this.onPressed,
//     this.text,
//     this.icon,
//     this.fontSize = 13.0,
//     this.padding = const EdgeInsets.symmetric(horizontal: 18.0, vertical: 4),
//     this.backgroundColor = const Color(0xff002175),
//     this.textColor = Colors.white,
//     this.elevation = 0.0,
//     this.shape = const RoundedRectangleBorder(
//         borderRadius: BorderRadius.all(Radius.circular(0))),
//     this.widget,
//     this.buttonSize,
//     this.borderColor,
//     this.borderWidth,
//     this.iconcolor,
//     this.iconSize,
//     this.fontWeight,
//     this.height,
//     this.prefixicon,
//     this.showVertically = false, // 👈 Default: horizontal layout
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: height,
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ButtonStyle(
//           fixedSize: WidgetStateProperty.all<Size?>(buttonSize),
//           backgroundColor:
//               WidgetStateProperty.resolveWith((states) => backgroundColor),
//           foregroundColor:
//               WidgetStateProperty.resolveWith((states) => textColor),
//           padding: WidgetStateProperty.all<EdgeInsetsGeometry>(padding),
//           shape: MaterialStateProperty.all<OutlinedBorder>(
//             shape.copyWith(
//               side: BorderSide(
//                 color: borderColor ?? Colors.transparent,
//                 width: borderWidth ?? 1.0,
//               ),
//             ),
//           ),
//           elevation: WidgetStateProperty.all<double>(elevation),
//         ),

//         // 🔹 Choose Row or Column based on showVertically
//         child: Flex(
//           direction: showVertically ? Axis.vertical : Axis.horizontal,
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             if (icon != null)
//               Icon(
//                 icon,
//                 color: iconcolor ?? textColor,
//                 size: iconSize,
//               ),
//             if (showVertically)
//               const SizedBox(height: 1)
//             else
//               const SizedBox(width: 5),
        
//             if (widget != null) widget!,
//             if (text != null)
//               Text(
//                 text!,
//                 style: TextStyle(
//                   fontSize: fontSize,
//                   fontWeight: fontWeight,
//                   color: textColor,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
        
//             if (showVertically)
//               const SizedBox(height: 4)
//             else
//               const SizedBox(width: 5),
        
//             if (prefixicon != null)
//               Icon(
//                 prefixicon,
//                 color: iconcolor ?? textColor,
//                 size: iconSize,
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String? text;
  final Widget? widget;
  final double fontSize;
  final FontWeight? fontWeight;
  final Size? buttonSize;
  final EdgeInsetsGeometry padding;
  final Color backgroundColor;
  final Color textColor;
  final double elevation;
  final OutlinedBorder shape;
  final Object? icon; // IconData or FaIconData
  final Color? iconcolor;
  final Color? borderColor;
  final double? borderWidth;
  final double? iconSize;
  final double? height;
  final Object? prefixicon; // IconData or FaIconData
  final bool showVertically;

  const CustomButton({
    super.key,
    required this.onPressed,
    this.text,
    this.icon,
    this.fontSize = 13.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 18.0, vertical: 4),
    this.backgroundColor = const Color(0xff002175),
    this.textColor = Colors.white,
    this.elevation = 0.0,
    this.shape = const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(0))),
    this.widget,
    this.buttonSize,
    this.borderColor,
    this.borderWidth,
    this.iconcolor,
    this.iconSize,
    this.fontWeight,
    this.height,
    this.prefixicon,
    this.showVertically = false, // Default: horizontal layout
  });

  Widget _buildIcon(Object? value) => switch (value) {
        FaIconData fa =>
          FaIcon(fa, color: iconcolor ?? textColor, size: iconSize),
        IconData data =>
          Icon(data, color: iconcolor ?? textColor, size: iconSize),
        _ => const SizedBox.shrink(),
      };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          fixedSize: WidgetStateProperty.all<Size?>(buttonSize),
          backgroundColor:
              WidgetStateProperty.resolveWith((states) => backgroundColor),
          foregroundColor:
              WidgetStateProperty.resolveWith((states) => textColor),
          padding: WidgetStateProperty.all<EdgeInsetsGeometry>(padding),
          shape: WidgetStateProperty.all<OutlinedBorder>(
            shape.copyWith(
              side: BorderSide(
                color: borderColor ?? Colors.transparent,
                width: borderWidth ?? 1.0,
              ),
            ),
          ),
          elevation: WidgetStateProperty.all<double>(elevation),
        ),
        // Row or Column based on showVertically
        child: Flex(
          direction: showVertically ? Axis.vertical : Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (icon != null) _buildIcon(icon),
            if (showVertically)
              const SizedBox(height: 1)
            else
              const SizedBox(width: 5),
            if (widget != null) widget!,
            if (text != null)
              Text(
                text!,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: fontWeight,
                  color: textColor,
                ),
                textAlign: TextAlign.center,
              ),
            if (showVertically)
              const SizedBox(height: 4)
            else
              const SizedBox(width: 5),
            if (prefixicon != null) _buildIcon(prefixicon),
          ],
        ),
      ),
    );
  }
}