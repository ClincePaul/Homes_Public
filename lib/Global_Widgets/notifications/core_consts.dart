import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/theme/base/app_fontsize.dart';
import 'package:homes/constants/color_consts.dart';

class CoreConsts {
  static String currentdate = '';
  static const kColorButton = Color(0xff00215E);
  static const kColorContainerL = Color(0xffF6F5F5);
  static const TextStyle kTextStyleH1 = TextStyle(
    color: Colors.white,
    fontSize: 40,
    fontWeight: FontWeight.bold,
    letterSpacing: 2,
  );
  static const TextStyle kTextStyleB1 = TextStyle(
    color: Colors.white,
    fontSize: 14,
  );
  static const BoxDecoration rounded20Container =
      BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(10)));

  void showCustomSnackBar({
    required BuildContext context,
   // IconData? leading = FontAwesomeIcons.circleExclamation,
   Object? leading = FontAwesomeIcons.circleExclamation,
    required String message,
    String? subMessage,
    required Color color,
    int duration = 2,
    VoidCallback? onButton1Pressed, // Now optional
    VoidCallback? onButton2Pressed, // Now optional
    String? button1Text, // Button text is optional
    String? button2Text, // Button text is optional
    Color? borderColor,
    bool showCloseIcon = true,
  }) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.all(Radius.circular(5)),
        side: BorderSide(color: borderColor ?? Colors.transparent),
      ),
      closeIconColor: ColorConstants.appBarColor,
      showCloseIcon: showCloseIcon,
      content: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            height: 35,
            width: 35,
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                color: color),
            // child: Center(
            //   child: FaIcon(
            //     leading,
            //     color: Colors.white,
            //   ),
            // ),
              child: Center(
              child: switch (leading) {
                FaIconData fa => FaIcon(fa, color: Colors.white),
                IconData icon => Icon(icon, color: Colors.white),
                _ => const SizedBox.shrink(),
              },
            ),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$message !!',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: Colors.blueGrey.shade800,
                      fontSize: FontSizes.subHeading(context),
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 3,
                ),
                if (subMessage != null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subMessage,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: FontSizes.body(context),
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Show Button 1 only if the corresponding callback is provided
                          if (onButton1Pressed != null)
                            TextButton(
                              onPressed: onButton1Pressed,
                              child: Text(
                                button1Text ?? 'Button 1',
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.blueGrey),
                              ),
                              // Default to 'Button 1' if null
                            ),
                          const SizedBox(width: 4),
                          // Show Button 2 only if the corresponding callback is provided
                          if (onButton2Pressed != null)
                            TextButton(
                              onPressed: onButton2Pressed,
                              child: Text(
                                button2Text ?? ' ',
                                style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.blueGrey.shade700,
                                    fontWeight: FontWeight.bold),
                              ),
                            )
                        ],
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: Colors.white,
      duration: Duration(seconds: duration),
      behavior: SnackBarBehavior.floating,
    ));
  }
}





//core const helper method----------------------------------------------------------------------------

  void coreconst(BuildContext context , String message ,String submessage){
   CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.circleExclamation,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightOrange2,
          message: message,
          subMessage: submessage,
          color: Colors.orange.shade700,
          duration: 3,
        );
  }


