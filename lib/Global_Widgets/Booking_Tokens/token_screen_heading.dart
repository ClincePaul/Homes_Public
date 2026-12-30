import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Icon_Button.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/View/appointment_folder/Booking_Screen.dart';
import 'package:provider/provider.dart';

Widget tokenScreenHeading({
  required BuildContext context,
  required String headingText,
 // required IconData lefticon,
  required Object lefticon,
  required bool showrightIcon,
  required LoginModel user,
}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.grey[50], // Background color for visualization

      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(5), // Circular bottom-left corner
        bottomRight: Radius.circular(5), // Circular bottom-right corner
      ),
    ),
    width: double.infinity,
    height: 40,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Icon(
        //   lefticon, // Replace with any FontAwesome icon
        //   color:
        //       Provider.of<ColorNotifier>(context).selectedColor, // Icon color
        //   size: 16,
        // ),
                switch (lefticon) {
          FaIconData fa => FaIcon(
              fa,
              color: Provider.of<ColorNotifier>(context).selectedColor,
              size: 16,
            ),
          IconData data => Icon(
              data,
              color: Provider.of<ColorNotifier>(context).selectedColor,
              size: 16,
            ),
          _ => const SizedBox.shrink(),
        },
        const SizedBox(width: 10), // Space between icon and text
        // Text
        Text(
          headingText, // Replace with your desired text
          style: const TextStyle(
              color: Color.fromARGB(255, 10, 80, 138), // Text color

              fontSize: 12,
              fontWeight: FontWeight.bold // Text size
              ),
        ),

        if (showrightIcon == true) ...[
          const Spacer(),
          CustomIconButton(
              onTap: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => PatientBookingScreen(
                              user: user,
                              availableRights: const [],
                            )));
              },
              icon: Icons.reply,
              iconColor: Provider.of<ColorNotifier>(context).selectedColor),
        ]
      ],
    ),
  );
}
