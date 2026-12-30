import 'package:flutter/material.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

// Widget selectioncontainer(
//     BuildContext context, String maintext, IconData lefticon , IconData? rightIcon , Color? bgColor , Color? maintextcolor) {
//   return Padding(
//     padding: const EdgeInsets.only(left: 8, right: 8),
//     child: Container(
//       padding: const EdgeInsets.all(8),
//       margin: const EdgeInsets.symmetric(vertical: 4),
//       decoration: BoxDecoration(
//         color: bgColor ?? Colors.white,
//         border: Border.all(
//           width: 1,
//           color: Colors.blueGrey.shade200,
//         ),
//         borderRadius: BorderRadius.circular(0),
//       ),
//       child: Row(
//         children: [
//           Icon(
//             lefticon,
//             size: 16,
//             color: maintextcolor ?? Provider.of<ColorNotifier>(context).selectedColor,
//           ),
//           const SizedBox(width: 5),
//           SizedBox(
//             height: 20,
//             child: VerticalDivider(
//               width: 1,
//               color: Colors.blueGrey.shade200,
//             ),
//           ),
//           const SizedBox(width: 5),
//           Expanded(
//             child: SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Text(
//                 maintext,
//                 style:TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 12,
//                   color: maintextcolor ?? const Color(0xFF37474F),
//                 ),
//               ),
//             ),
//           ),
//           Align(
//             alignment: Alignment.centerRight,
//             child: Icon(
//               rightIcon ?? Icons.arrow_outward, 
//               size: 20,
//               color: Provider.of<ColorNotifier>(context).selectedColor,
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }


import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

Widget selectioncontainer(
    BuildContext context,
    String maintext,
    Object lefticon, // IconData or FaIconData
    Object? rightIcon, // IconData or FaIconData
    Color? bgColor,
    Color? maintextcolor) {
  final selectedColor = Provider.of<ColorNotifier>(context).selectedColor;

  Widget buildIcon(Object icon, double size, Color color) => switch (icon) {
        FaIconData fa => FaIcon(fa, size: size, color: color),
        IconData data => Icon(data, size: size, color: color),
        _ => const SizedBox.shrink(),
      };

  return Padding(
    padding: const EdgeInsets.only(left: 8, right: 8),
    child: Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: bgColor ?? Colors.white,
        border: Border.all(
          width: 1,
          color: Colors.blueGrey.shade200,
        ),
        borderRadius: BorderRadius.circular(0),
      ),
      child: Row(
        children: [
          buildIcon(lefticon, 16, maintextcolor ?? selectedColor),
          const SizedBox(width: 5),
          SizedBox(
            height: 20,
            child: VerticalDivider(
              width: 1,
              color: Colors.blueGrey.shade200,
            ),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text(
                maintext,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: maintextcolor ?? const Color(0xFF37474F),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: buildIcon(
                rightIcon ?? Icons.arrow_outward, 20, selectedColor),
          ),
        ],
      ),
    ),
  );
}