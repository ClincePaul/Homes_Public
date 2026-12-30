// import 'package:flutter/material.dart';
// import 'package:homes/theme/base/app_fontsize.dart';

// class EmptyWidget extends StatelessWidget {
//   final String main;
//   final String message;
//   final IconData icon;
//   final Color color;
//   final Color? mainTextColor;
//   final Color? messageTextColor;
//     final FontStyle? mainFontstyle;
//     final FontStyle? messageFontStyle;
//     final double? iconsize;

//   const EmptyWidget(
//       {super.key,
//       required this.message,
//       this.icon = Icons.error_outline_outlined,
//       required this.color,
//       required this.main,
//       this.mainTextColor,
//       this.messageTextColor,
//       this.mainFontstyle,
//       this.messageFontStyle,
//       this.iconsize,
//       });

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             icon,
//             color: color,
//             size: iconsize ?? 40,
//           ),
//           const SizedBox(height: 10.0),
//           Text(
//             '$main !!',textAlign: TextAlign.center,
//             style:  TextStyle(
//               fontSize: FontSizes.heading(context),
//               fontWeight: FontWeight.bold,
//               color: mainTextColor,
//               fontStyle: mainFontstyle
//               ),
//           ),
//           const SizedBox(height: 5),
//           Text(
//             message,
//             textAlign: TextAlign.center,
//             style: TextStyle(
//              fontSize: FontSizes.subHeading(context),
//               color: messageTextColor ?? Colors.grey,
//               fontStyle: messageFontStyle,
//               fontWeight: FontWeight.bold
//               ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/theme/base/app_fontsize.dart';

class EmptyWidget extends StatelessWidget {
  final String main;
  final String message;
  final Object icon; // IconData or FaIconData
  final Color color;
  final Color? mainTextColor;
  final Color? messageTextColor;
  final FontStyle? mainFontstyle;
  final FontStyle? messageFontStyle;
  final double? iconsize;

  const EmptyWidget({
    super.key,
    required this.message,
    this.icon = Icons.error_outline_outlined,
    required this.color,
    required this.main,
    this.mainTextColor,
    this.messageTextColor,
    this.mainFontstyle,
    this.messageFontStyle,
    this.iconsize,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          switch (icon) {
            FaIconData fa => FaIcon(fa, color: color, size: iconsize ?? 40),
            IconData data => Icon(data, color: color, size: iconsize ?? 40),
            _ => const SizedBox.shrink(),
          },
          const SizedBox(height: 10.0),
          Text(
            '$main !!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: FontSizes.heading(context),
              fontWeight: FontWeight.bold,
              color: mainTextColor,
              fontStyle: mainFontstyle,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: FontSizes.subHeading(context),
              color: messageTextColor ?? Colors.grey,
              fontStyle: messageFontStyle,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}