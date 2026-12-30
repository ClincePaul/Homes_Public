import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/Cards/AppointmentCard/appointmentCard.dart';
import 'package:homes/Global_Widgets/Cards/card_helpers/card_slide_helper.dart';
import 'package:homes/Global_Widgets/notifications/FlushBar.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/Postpone_Folder/Individual_Postpone/ind_postpone.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:provider/provider.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

ActionPane buildApptCardEndActionPane({
  required BuildContext context,
  required Appointmentcard widget, // pass the doctor widget
}) {
  return ActionPane(
    motion: const ScrollMotion(), // Slide animation
    children: [
      CustomSlidableAction(
          autoClose: true,
          backgroundColor:
              Provider.of<ColorNotifier>(context, listen: false).selectedColor,
          foregroundColor: Colors.white,
          onPressed: (BuildContext context) {
            if (widget.screenName == 'Phone_Booking' &&
                widget.postponeabilitystatus == 0) {
              //coreconst(context, '', "Please make sure to enter ID.");
              if (context.mounted) {
                CoreConsts().showFlushBarNotification(
                  context: context,
                  showCloseIcon: true,
                  borderColor: ColorConstants.brightOrange,
                  message: "Postpone Unavailable",
                  subMessage:
                      "Postpone is not supported for this booking type. Please proceed via Appointment Screen",
                  color: ColorConstants.brightOrange,
                  duration: 3,
                );
              }
            } else {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => IndvidualPostpone(
                            user: widget.user,
                            patient: widget.patient!,
                            bookingType: widget.bookingType,
                            bookingTypeColor: widget.bookingTypeColor,
                            bookingTypename: widget.bookingTypename,
                            appointmentdate: widget.appointmentdate,
                            hosuconsultant: widget.hosuconsultant,
                            consultantName: widget.consultant,
                            clinicalUnit: widget.clinicalUnit,
                            whichScreen: widget.screenName,
                          )));
            }
          },
          child: buildSlidableChild(
              FontAwesomeIcons.arrowsLeftRight, 'Postpone', context)),
    ],
  );
}
