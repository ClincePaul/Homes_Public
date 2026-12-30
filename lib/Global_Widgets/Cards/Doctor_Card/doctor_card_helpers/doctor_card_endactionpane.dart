// lib/widgets/doctor_action_pane.dart
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/Cards/card_helpers/card_slide_helper.dart';
import 'package:homes/View/appointment_folder/TokenAvailability_Folder/token_availability_screen.dart';
import 'package:homes/View/appointment_folder/TokenList_&_BookedPatients_Screen/TokenList_&_BookedPatients.dart';
import 'package:homes/View/appointment_folder/appointment_chart/appointment_chart_main.dart';
import 'package:provider/provider.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

ActionPane buildDoctorEndActionPane({
  required BuildContext context,
  required DoctorTile widget, // pass the doctor widget
  required dynamic sectiondata, // pass additional data needed
  required int hospitalCentreCode,
}) {
  return ActionPane(
    motion: const DrawerMotion(),
    extentRatio: 0.7,
    children: [
      CustomSlidableAction(
          autoClose: false, //"The reason this became false is that when the user navigates to the Token List screen and then returns, they need to know which doctor they originally selected."
          backgroundColor: Provider.of<ColorNotifier>(context, listen: false).selectedColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.all(0),
          onPressed: (BuildContext context) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => TokenlistandBookedpatients(
                  user: widget.user,
                  Doctortile: widget,
                  workingstatus: false,
                  showPhoneTokensInsteadOfAllTokens:
                      widget.showPhoneTokensInsteadOfAllTokens ?? false,
                ),
              ),
            );
          },
          child: buildSlidableChild(
              Icons.group, 'Token List \n Booked Patients', context)),
      CustomSlidableAction(
        autoClose:
            false, //"The reason this became false is that when the user navigates to the Token List screen and then returns, they need to know which doctor they originally selected."
        backgroundColor:
            Provider.of<ColorNotifier>(context, listen: false).selectedColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(0),
        onPressed: (BuildContext context) {
   
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => AppointmentChartMain(
                        doctorcard: widget,
                        user: widget.user,
                        hosuhospital: sectiondata,
                        hospitalCentreCode: hospitalCentreCode,
                      )));
        },
        child: buildSlidableChild(
            MdiIcons.chartBox, 'Appointment \n Chart', context),
      ),
      CustomSlidableAction(
        autoClose:
            false, //"The reason this became false is that when the user navigates to the Token List screen and then returns, they need to know which doctor they originally selected."
        backgroundColor:
            Provider.of<ColorNotifier>(context, listen: false).selectedColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(0),
        onPressed: (BuildContext context) {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => TokenHistoryScreen(
                        doctorcard: widget,
                        user: widget.user,
                      )));
        },
        child: buildSlidableChild(
            MdiIcons.noteSearch, 'Token \n Availability', context),
      ),
    ],
  );
}

