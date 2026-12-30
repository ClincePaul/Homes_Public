import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart' show showLeaveWithoutConsultingDialog;
import 'package:homes/constants/color_consts.dart';


void showBookingStatusMessage(
  BuildContext context,
  String message,) {
  showLeaveWithoutConsultingDialog.show(
    context: context,
    confirmButtonColor: const Color.fromARGB(255, 250, 122, 18),
    
    headerBackgroundColor: ColorConstants.brightOrange2,
    heading: 'Confirm Appointment',
    message: message,
    headingTextColor: Colors.white,
    cancelbuttoncolor: Colors.green,
    confirmbuttontextcolor: ColorConstants.tintWhite,
   confirmButtonText: 'Ok',
    onlyshowconfirmbutton: true,
  );
}


