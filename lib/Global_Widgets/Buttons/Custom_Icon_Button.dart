// import 'package:flutter/material.dart';

// class CustomIconButton extends StatelessWidget {
//   final VoidCallback onTap;
//   final IconData icon;
//   final Color iconColor;
//   final double iconSize;
//   final double buttonSize;
//   final String? text;

//   const CustomIconButton({
//     Key? key,
//     required this.onTap,
//     required this.icon,
//     this.iconColor = Colors.black,
//     this.iconSize = 22.0,
//     this.buttonSize = 40,
//     this.text
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MouseRegion(
//       cursor: SystemMouseCursors.click, // Show click cursor on hover
//       child: SizedBox(
//         width: buttonSize,
//         height: buttonSize,
//         child: IconButton(
//           onPressed: onTap,
//           icon: Icon(
//             icon,
//             color: iconColor,
//             size: iconSize,
//           ),

//           padding: EdgeInsets.zero,
//           splashRadius: buttonSize / 2,
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomIconButton extends StatelessWidget {
  final VoidCallback? onTap;
   final Object icon;
  final Color iconColor;
  final double iconSize;
  final double buttonSize;
  final String? text;
  final Color? textColor;
  final double? textFontsize;
  final FontWeight? textfontweight;

  const CustomIconButton({
    Key? key,
    this.onTap,
    required this.icon,
    this.iconColor = Colors.black,
    this.iconSize = 22.0,
    this.buttonSize = 40,
    this.text,
    this.textColor,
    this.textFontsize,
    this.textfontweight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(buttonSize / 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // SizedBox(
            //   width: buttonSize,
            //   height: buttonSize,
            //   child: Icon(
            //     icon,
            //     color: iconColor,
            //     size: iconSize,
            //   ),
            // ),
                        SizedBox(
              width: buttonSize,
              height: buttonSize,
              child: Center(
                child: switch (icon) {
                  FaIconData fa =>
                    FaIcon(fa, color: iconColor, size: iconSize),
                  IconData data =>
                    Icon(data, color: iconColor, size: iconSize),
                  _ => const SizedBox.shrink(),
                },
              ),
            ),
            // Show text if it's not null or empty
            if ((text?.isNotEmpty ?? false))
              Padding(
                padding: const EdgeInsets.only(top: 0),
                child: Text(
                  text ?? '',
                  style: TextStyle(
                    fontWeight: textfontweight,
                    color: textColor ?? iconColor,
                    fontSize: textFontsize ?? 11,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
