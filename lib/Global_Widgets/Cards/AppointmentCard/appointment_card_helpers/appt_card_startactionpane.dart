import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Cards/AppointmentCard/appointmentCard.dart';
import 'package:homes/Global_Widgets/Cards/card_helpers/card_slide_helper.dart';
import 'package:provider/provider.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

ActionPane buildApptCardStartActionPane({
  required BuildContext context,
  required Appointmentcard widget, // pass the doctor widget
  required VoidCallback callPrintFunction,
}) {
  return ActionPane(
    motion: const ScrollMotion(),
     extentRatio: 0.35,
     children: [
    if (widget.hocoRegistration != null && widget.hocobooking != null)
      CustomSlidableAction(
          autoClose: true,
          backgroundColor:
              Provider.of<ColorNotifier>(context, listen: false).selectedColor,
          foregroundColor: Colors.white,
          onPressed: (BuildContext context) {
            callPrintFunction();
          },
          child: buildSlidableChild(Icons.remove_red_eye, 'View', context)),
  ]);
}
