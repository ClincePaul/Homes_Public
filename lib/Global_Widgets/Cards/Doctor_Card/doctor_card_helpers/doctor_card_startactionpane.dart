// lib/widgets/doctor_action_pane.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Cards/Doctor_Card/Doctortile.dart';
import 'package:homes/Global_Widgets/Cards/card_helpers/card_slide_helper.dart';
import 'package:provider/provider.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

ActionPane buildDoctorStartActionPane({
  required BuildContext context,
  required DoctorTile widget, // pass the doctor widget
  required VoidCallback callPreviousVisits,
}) {
  return ActionPane(
    motion: const DrawerMotion(),
    extentRatio: 0.35,
    children: [
      if (widget.formerpatient == true)
        CustomSlidableAction(
          autoClose: true,
          backgroundColor:
              Provider.of<ColorNotifier>(context, listen: false).selectedColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.all(0),
          onPressed: (BuildContext context) {
            callPreviousVisits();
          },
          child:buildSlidableChild(FontAwesomeIcons.bedPulse,'Previous Visits',context)

        ),
    ],
  );
}
