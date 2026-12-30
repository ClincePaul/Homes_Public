import 'package:flutter/material.dart';
import 'package:homes/theme/base/app_fontsize.dart';

Widget shownodataimageandmessage(context, String image, double height,
    double width, String maintext, bool subtext , String submessage , Color maintextcolor) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Image.asset(
        image, // Use your placeholder image
        height: height,
        width: width,
      ),
      // Space between image and text
      Text(
        maintext,
        style: TextStyle(
            fontSize: FontSizes.subHeading(context),
            fontWeight: FontWeight.bold,
            color:maintextcolor),
      ),

      if (subtext == true) ...[
        const SizedBox(
          height: 4,
        ),
        Text(
          submessage,
          style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade500),
        ),
      ]
    ],
  );
}