
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:another_flushbar/flushbar.dart';
import 'package:homes/theme/base/app_fontsize.dart';

extension CoreFlushbar on CoreConsts {
  void showFlushBarNotification({
    required BuildContext context,
  //  IconData? leading = FontAwesomeIcons.circleExclamation,
      Object? leading = FontAwesomeIcons.circleExclamation,
    required String message,
    String? subMessage,
    required Color color,
    int duration = 2,
    Color? borderColor,
    bool showCloseIcon = true,
    VoidCallback? onButton1Pressed,
    VoidCallback? onButton2Pressed,
    String? button1Text,
    String? button2Text,
  }) {
    Flushbar(
      margin: const EdgeInsets.all(12),
      borderRadius: BorderRadius.circular(2),
      backgroundColor: Colors.white,
      duration: Duration(seconds: duration),
      flushbarPosition: FlushbarPosition.TOP,
      isDismissible: true,
      borderColor: borderColor ?? color,
      boxShadows:const [
        BoxShadow(
          color: Colors.black12,
          offset: Offset(0.0, 2.0),
          blurRadius: 6.0,
        )
      ],
      padding: const EdgeInsets.all(12),
      icon: Padding(
        padding: const EdgeInsets.only(left: 10 ,right: 2),
        child: Container(
          height: 35,
          width: 35,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(4)),
            color: color,
          ),
          // child: Center(
          //   child: FaIcon(
          //     leading,
          //     color: Colors.white,
          //     size: 17,
          //   ),
          // ),
                    child: Center(
            child: switch (leading) {
              FaIconData fa => FaIcon(fa, color: Colors.white, size: 17),
              IconData data => Icon(data, color: Colors.white, size: 17),
              _ => const SizedBox.shrink(),
            },
          ),
        ),
      ),

      mainButton: showCloseIcon
        
          ? CustomIconButton(onTap: (){
           Navigator.of(context).pop();
          },
           icon:Icons.close,
           iconColor: Colors.black54,
           iconSize: 20, 
           )
          : null,
      
      messageText: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
       
          Text(
            '$message !!',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.blueGrey.shade800,
              fontSize: FontSizes.subHeading(context)-1,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (subMessage != null) ...[
            const SizedBox(height: 4),
            Text(
              subMessage,
              style:  TextStyle(
                color: Colors.grey,
              fontSize: FontSizes.body(context)-1,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (onButton1Pressed != null)
                  TextButton(
                    onPressed: onButton1Pressed,
                    child: Text(
                      button1Text ?? 'Button 1',
                      style:  TextStyle(
                         fontSize: FontSizes.body(context)
, color: Colors.blueGrey),
                    ),
                  ),
                if (onButton2Pressed != null)
                  TextButton(
                    onPressed: onButton2Pressed,
                    child: Text(
                      button2Text ?? ' ',
                      style: TextStyle(
                          fontSize: FontSizes.body(context)
,
                          color: Colors.blueGrey.shade700,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            ),
          ]
        ],
      ),
    ).show(context);
  }
}


