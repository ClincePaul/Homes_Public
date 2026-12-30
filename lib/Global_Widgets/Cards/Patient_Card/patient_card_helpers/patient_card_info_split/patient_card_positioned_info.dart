import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Buttons/Custom_Button.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/Patient_BookingCard.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/PatientCard_helper_methods.dart';
import 'package:homes/Global_Widgets/Cards/Patient_Card/patient_card_helpers/consult_Time_circle_widget.dart';
import 'package:homes/View/op_ip_common_report_folder/opip_common_report_screen.dart';
import 'package:provider/provider.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';

List<Widget> buildPatientCardPositionedInfo({
  required BuildContext context,
  required double screenWidth,
  required int blockCount,
  required PatientCard widget,
  required VoidCallback cardPrintFunction,
  required VoidCallback labelPrintFunction,
}) {
  final color =
      Provider.of<ColorNotifier>(context, listen: false).selectedColor;

  final List<Widget> widgets = [];

  if (widget.forbedscreensize != true &&
      !Platform.isAndroid &&
      !Platform.isIOS &&
      (widget.whichScreen == 'Booking_Screen' ||
          widget.whichScreen == 'IpBilling' ||
          widget.whichScreen == 'OP_Billing' ||
          widget.whichScreen == 'Phone_Booking')) {
    widgets.add(
      Positioned(
        right: 10,
        bottom: 4,
        child: SizedBox(
            width: 35,
            height: 35,
            child: CustomButton(
              onPressed: () async {
                cardPrintFunction();
              },
              text: 'Card',
              icon: Icons.print,
              iconSize: 16,
              iconcolor: Colors.white,
              textColor: Colors.white,
              fontSize: 9,
              backgroundColor: color,
              showVertically: true,
              padding: const EdgeInsets.only(top: 2),
            )),
      ),
    );

    widgets.add(
      Positioned(
        right: 50,
        bottom: 4,
        child: SizedBox(
            width: 32,
            height: 35,
            child: CustomButton(
              onPressed: () async {
                labelPrintFunction();
              },
              text: 'Label',
              icon: Icons.label_important,
              iconSize: 16,
              iconcolor: Colors.white,
              textColor: Colors.white,
              fontSize: 9,
              backgroundColor: color,
              showVertically: true,
              padding: const EdgeInsets.only(top: 2),
            )),
      ),
    );
  }


  if (widget.showReportOption == true &&
      (widget.hopapatientblocking ?? 0) == 0 &&
      (widget.whichScreen == 'OP_Billing' ||
          widget.whichScreen == 'IpBilling')) {
    widgets.add(
      Positioned(
        right: 88,
        bottom: 4,
        child: SizedBox(
            width: 36,
            height: 35,
            child: CustomButton(
              onPressed: () async {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => OpipCommonReportScreen(
                            user: widget.user,
                            patient: widget,
                          )),
                );
//                 showOpipCommonReportBottomSheet(
//   context,
//   widget.user,
//   widget,
// );
              },
              text: 'Report',
              icon: Icons.receipt,
              iconSize: 16,
              iconcolor: Colors.white,
              textColor: Colors.white,
              fontSize: 9,
              backgroundColor: color,
              showVertically: true,
              padding: const EdgeInsets.only(top: 2),
            )),
      ),
    );
  }


  if (blockCount > 0) {
    widgets.add(
      Positioned(
        right: screenWidth > 800 ? 120 : 8,
        top: 30,
        child: patientblockText(),
      ),
    );
  }

  if (widget.whichScreen == 'Appointment_Chart' &&
      ((widget.consultationtime?.trim().isNotEmpty ?? false) ||
          ((widget.tokenNo ?? 0) > 0))) {
    widgets.add(Positioned(
        right: screenWidth > 800 ? 40 : 8,
        top: 10,
        child: TimeCircleWidget(
            screenWidth: screenWidth,
            time: widget.consultationtime ?? '',
            count: widget.tokenNo ?? 0,
            tokencolor: widget.tokenColor)));
  }

  return widgets;
}
