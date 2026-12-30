// import 'package:flutter/material.dart';
// import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
// import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
// import 'package:homes/Global_Widgets/blink_any_widgets/blink_widget.dart';
// import 'package:homes/Providers/Color_Changer_provider.dart';
// import 'package:provider/provider.dart';

// class CustomBottomSheet {
//   static void show({
//     required BuildContext context,
//     String? headerText,
//     IconData? headerIcon,
//     double? headericonSize,
//     double? gapbtheadbody,
//     Widget Function(BuildContext context, ScrollController scrollController)?
//         builder,
//     Widget? child,
//     double? height, // optional pixel height override
//     bool isDismissible = false,
//     bool enableDrag = false,
//     Color backgroundColor = Colors.white,
//     Color? headerIconColor,
//     VoidCallback? showYourCustomIconOnTap,
//     IconData? showYourCustomIconName,
//     String? showYourCustomButtonNmae,
//     bool? blinkShowYourCustomButton,
//     ShapeBorder shape = const RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
//     ),
//     VoidCallback? onClose,
//   }) {
//     assert(builder != null || child != null,
//         'Either builder or child must be provided');

//     final mediaQuery = MediaQuery.of(context);
//     final screenHeight = mediaQuery.size.height;
//     final screenWidth = mediaQuery.size.width;

//     // Determine default height fraction based on screen width (device type)
//     double defaultHeightFraction;
//     if (screenWidth < 600) {
//       // Mobile
//       defaultHeightFraction = 0.82;
//     } else if (screenWidth >= 600 && screenWidth < 1024) {
//       // Tablet
//       defaultHeightFraction = 0.70;
//     } else {
//       // Desktop / Large screen
//       defaultHeightFraction = 0.85;
//     }

//     // Use provided height or default fraction converted to fraction of screen height
//     double sheetHeightFraction = defaultHeightFraction;
//     if (height != null) {
//       sheetHeightFraction = height / screenHeight;
//       if (sheetHeightFraction > 1) sheetHeightFraction = 1;
//     }

//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       isDismissible: isDismissible,
//       enableDrag: enableDrag,
//       backgroundColor: backgroundColor,
//       shape: shape,
//       builder: (BuildContext context) {
//         return DraggableScrollableSheet(
//           shouldCloseOnMinExtent: false,
//           expand: false,
//           initialChildSize: sheetHeightFraction,
//           minChildSize: sheetHeightFraction,
//           maxChildSize: sheetHeightFraction,
//           builder: (context, scrollController) {
//             return Column(
//               children: [
//                 if (headerText != null || headerIcon != null) ...[
//                   Padding(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
//                     child: Row(
//                       children: [
//                         if (headerIcon != null)
//                           Icon(
//                             headerIcon,
//                             size: headericonSize ?? 20,
//                             color: headerIconColor ??
//                                 Provider.of<ColorNotifier>(context)
//                                     .selectedColor,
//                           ),
//                         if (headerIcon != null)
//                           SizedBox(width: gapbtheadbody ?? 5),
//                         if (headerText != null)
//                           Expanded(
//                             child: Text(
//                               headerText,
//                               style: const TextStyle(
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         if (showYourCustomIconOnTap != null)
//                           Padding(
//                               padding: const EdgeInsets.only(top: 3, right: 3),
//                               child: (blinkShowYourCustomButton ?? false)
//                                   ? BlinkingWidget(
//                                       child: showYourCustomButton(
//                                         context: context,
//                                         showYourCustomButtonNmae: showYourCustomButtonNmae ?? 'Button',
//                                         showYourCustomIconName: showYourCustomIconName ,
//                                         showYourCustomIconOnTap: () {
//                                           showYourCustomIconOnTap();
//                                         },

//                                       ),
//                                     )
//                                   : showYourCustomButton(
//                                      context: context,
//                                         showYourCustomButtonNmae: showYourCustomButtonNmae ?? 'Button',
//                                         showYourCustomIconName: showYourCustomIconName ,
//                                         showYourCustomIconOnTap: () {
//                                           showYourCustomIconOnTap();
//                                         },
//                                   )),
//                         CustomIconButton(
//                           onTap: () {
//                             if (onClose != null) {
//                               onClose();
//                             } else {
//                               Navigator.of(context).pop();
//                             }
//                           },
//                           icon: Icons.cancel,
//                           iconColor:
//                               Provider.of<ColorNotifier>(context).selectedColor,
//                           buttonSize: 30,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//                 Expanded(
//                   child: child ?? builder!(context, scrollController),
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }

//  static Widget showYourCustomButton({
//     required BuildContext context,
//     required VoidCallback showYourCustomIconOnTap,
//     required IconData? showYourCustomIconName,
//     required String showYourCustomButtonNmae,
//   }) {
//     return SizedBox(
//       height: 24,
//       child: CustomButton(
//         onPressed: () {
//           showYourCustomIconOnTap();
//         },
//         icon: showYourCustomIconName ?? Icons.double_arrow,
//         text: showYourCustomButtonNmae,
//         backgroundColor: Colors.blue.withValues(alpha: 0.7),
//         textColor: Colors.white,
//         fontSize: 14,
//         fontWeight: FontWeight.w500,
//         iconSize: 20,
//         padding: const EdgeInsets.only(left: 4, right: 4, bottom: 10, top: 2),
//         shape: RoundedRectangleBorder(
//             borderRadius: BorderRadiusGeometry.circular(3)),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/blink_any_widgets/blink_widget.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

class CustomBottomSheet {
  static void show({
    required BuildContext context,
    String? headerText,
    Object? headerIcon, // IconData or FaIconData
    double? headericonSize,
    double? gapbtheadbody,
    Widget Function(BuildContext context, ScrollController scrollController)?
        builder,
    Widget? child,
    double? height, // optional pixel height override
    bool isDismissible = false,
    bool enableDrag = false,
    Color backgroundColor = Colors.white,
    Color? headerIconColor,
    VoidCallback? showYourCustomIconOnTap,
    Object? showYourCustomIconName, // IconData or FaIconData
    String? showYourCustomButtonNmae,
    bool? blinkShowYourCustomButton,
    ShapeBorder shape = const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
    ),
    VoidCallback? onClose,
  }) {
    assert(builder != null || child != null,
        'Either builder or child must be provided');

    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;

    // Determine default height fraction based on screen width (device type)
    double defaultHeightFraction;
    if (screenWidth < 600) {
      // Mobile
      defaultHeightFraction = 0.82;
    } else if (screenWidth >= 600 && screenWidth < 1024) {
      // Tablet
      defaultHeightFraction = 0.70;
    } else {
      // Desktop / Large screen
      defaultHeightFraction = 0.85;
    }

    // Use provided height or default fraction converted to fraction of screen height
    double sheetHeightFraction = defaultHeightFraction;
    if (height != null) {
      sheetHeightFraction = height / screenHeight;
      if (sheetHeightFraction > 1) sheetHeightFraction = 1;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: backgroundColor,
      shape: shape,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          shouldCloseOnMinExtent: false,
          expand: false,
          initialChildSize: sheetHeightFraction,
          minChildSize: sheetHeightFraction,
          maxChildSize: sheetHeightFraction,
          builder: (context, scrollController) {
            return Column(
              children: [
                if (headerText != null || headerIcon != null) ...[
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                    child: Row(
                      children: [
                        if (headerIcon != null)
                          switch (headerIcon) {
                            FaIconData fa => FaIcon(
                                fa,
                                size: headericonSize ?? 20,
                                color: headerIconColor ??
                                    Provider.of<ColorNotifier>(context)
                                        .selectedColor,
                              ),
                            IconData data => Icon(
                                data,
                                size: headericonSize ?? 20,
                                color: headerIconColor ??
                                    Provider.of<ColorNotifier>(context)
                                        .selectedColor,
                              ),
                            _ => const SizedBox.shrink(),
                          },
                        if (headerIcon != null)
                          SizedBox(width: gapbtheadbody ?? 5),
                        if (headerText != null)
                          Expanded(
                            child: Text(
                              headerText,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        if (showYourCustomIconOnTap != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 3, right: 3),
                            child: (blinkShowYourCustomButton ?? false)
                                ? BlinkingWidget(
                                    child: showYourCustomButton(
                                      context: context,
                                      showYourCustomButtonNmae:
                                          showYourCustomButtonNmae ?? 'Button',
                                      showYourCustomIconName:
                                          showYourCustomIconName,
                                      showYourCustomIconOnTap:
                                          showYourCustomIconOnTap,
                                    ),
                                  )
                                : showYourCustomButton(
                                    context: context,
                                    showYourCustomButtonNmae:
                                        showYourCustomButtonNmae ?? 'Button',
                                    showYourCustomIconName:
                                        showYourCustomIconName,
                                    showYourCustomIconOnTap:
                                        showYourCustomIconOnTap,
                                  ),
                          ),
                        CustomIconButton(
                          onTap: () {
                            if (onClose != null) {
                              onClose();
                            } else {
                              Navigator.of(context).pop();
                            }
                          },
                          icon: Icons.cancel,
                          iconColor:
                              Provider.of<ColorNotifier>(context).selectedColor,
                          buttonSize: 30,
                        ),
                      ],
                    ),
                  ),
                ],
                Expanded(
                  child: child ?? builder!(context, scrollController),
                ),
              ],
            );
          },
        );
      },
    );
  }

  static Widget showYourCustomButton({
    required BuildContext context,
    required VoidCallback showYourCustomIconOnTap,
    required Object? showYourCustomIconName,
    required String showYourCustomButtonNmae,
  }) {
    return SizedBox(
      height: 24,
      child: CustomButton(
        onPressed: showYourCustomIconOnTap,
        icon: showYourCustomIconName ?? Icons.double_arrow,
        text: showYourCustomButtonNmae,
        backgroundColor: Colors.blue.withValues(alpha: 0.7),
        textColor: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        iconSize: 20,
        padding: const EdgeInsets.only(left: 4, right: 4, bottom: 10, top: 2),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(3)),
      ),
    );
  }
}