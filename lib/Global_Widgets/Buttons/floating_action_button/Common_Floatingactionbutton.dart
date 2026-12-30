// import 'package:flutter/material.dart';
// import 'package:homes/Providers/Color_Changer_provider.dart';
// import 'package:homes/theme/base/app_fontsize.dart';
// import 'package:provider/provider.dart';
// Widget commonFloatingActionButton({
//   required BuildContext context,
//    VoidCallback? onPressed,
//     required double height,
//     required double width,
//     required  String herotag,
//     String? buttonname,
//     IconData? icon,
//     IconData? topicon,
//     double? topiconsize,
//     double? iconsize,
//     double? SizedBoxheight_between_topicon_and_text,
//     Color? buttoncolor,
//     double? buttonTextFontSize,
//     double? padding,
// }) {
//   return SizedBox(
//     width: width,
//     height: height,
//     child: FloatingActionButton(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(3),
//       ),
//       heroTag: herotag,
//       onPressed: onPressed,
//       backgroundColor: buttoncolor ?? Provider.of<ColorNotifier>(context).selectedColor,
//       child: Padding(
//         padding: EdgeInsets.all(padding ?? 0),
//         child: FittedBox(
//           child:topicon != null ? 
//           Column(
//             children: [
               
//                 Icon(
//                 topicon,
//                 color: Colors.white,
//                 size: topiconsize ?? 18,
//               ),
//               SizedBox(height: SizedBoxheight_between_topicon_and_text ?? 5),
        
//               if(buttonname?.isNotEmpty ?? false)
//               Text(
//                 buttonname ?? '',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                   fontSize:  buttonTextFontSize ?? FontSizes.body(context)-1,
//                 ),
//               ),
//             ],
//           ) :
        
//            Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               if(buttonname?.isNotEmpty ?? false)
//               Text(
//                 buttonname ?? '',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                   fontSize:  buttonTextFontSize ?? FontSizes.body(context),
//                 ),
//               ),
             
//               if(icon != null)...[
//               const SizedBox(width: 5),
//                Icon(
//                 icon,
//                 color: Colors.white,
//                 size: iconsize ?? 18,
//               ),
//               ]
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:provider/provider.dart';

Widget commonFloatingActionButton({
  required BuildContext context,
  VoidCallback? onPressed,
  required double height,
  required double width,
  required String herotag,
  String? buttonname,
  Object? icon, // IconData or FaIconData
  Object? topicon, // IconData or FaIconData
  double? topiconsize,
  double? iconsize,
  double? SizedBoxheight_between_topicon_and_text,
  Color? buttoncolor,
  double? buttonTextFontSize,
  double? padding,
}) {
  Widget buildIcon(Object value, double size) => switch (value) {
        FaIconData fa => FaIcon(fa, color: Colors.white, size: size),
        IconData data => Icon(data, color: Colors.white, size: size),
        _ => const SizedBox.shrink(),
      };

  return SizedBox(
    width: width,
    height: height,
    child: FloatingActionButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
      ),
      heroTag: herotag,
      onPressed: onPressed,
      backgroundColor:
          buttoncolor ?? Provider.of<ColorNotifier>(context).selectedColor,
      child: Padding(
        padding: EdgeInsets.all(padding ?? 0),
        child: FittedBox(
          child: topicon != null
              ? Column(
                  children: [
                    buildIcon(topicon, topiconsize ?? 18),
                    SizedBox(
                        height: SizedBoxheight_between_topicon_and_text ?? 5),
                    if (buttonname?.isNotEmpty ?? false)
                      Text(
                        buttonname ?? '',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: buttonTextFontSize ??
                              FontSizes.body(context) - 1,
                        ),
                      ),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (buttonname?.isNotEmpty ?? false)
                      Text(
                        buttonname ?? '',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize:
                              buttonTextFontSize ?? FontSizes.body(context),
                        ),
                      ),
                    if (icon != null) ...[
                      const SizedBox(width: 5),
                      buildIcon(icon, iconsize ?? 18),
                    ],
                  ],
                ),
        ),
      ),
    ),
  );
}