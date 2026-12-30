import 'package:flutter/material.dart';
import 'package:homes/View/Bed_Folder/Bed_Screen_helper_Methods.dart';
import 'package:homes/constants/color_consts.dart';

Widget bottomIndicator(BuildContext context) {
  return Container(
    height: 42,
    color: Colors.grey.shade200,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.only(left: 10, right: 10, top: 3, bottom: 3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              bottomindicatorcontainers(
                  context, const Color.fromARGB(255, 6, 126, 10), 'Vacant'),
              const SizedBox(
                height: 4,
              ),
              bottomindicatorcontainers(
                  context, ColorConstants.brightRed, 'Occupied'),
            ],
          ),
        ),
        const Spacer(),
        Padding(
          padding:
              const EdgeInsets.only(left: 10, top: 3, bottom: 3, right: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              bottomindicatorcontainers(
                  context, Colors.blue, 'Retained'),
              const SizedBox(
                height: 4,
              ),
              bottomindicatorcontainers(
                  context, ColorConstants.brightOrange2, 'Discharged'),
            ],
          ),
        ),
      ],
    ),
  );
}
