import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/Dialogue_Boxes/error_dialogue_boxes_helper_method.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/View/Registration_Folder/registration_screen.dart';

/// Shows a Slide Up Dialog with a title and message
void showDobWarningMessage({
  required BuildContext context,
  required LoginModel user,
  String? mobileNo,
  required int hopapatient,
  required String whichScreen,
  required String patientId,
  required bool showpatientdetails,
  required VoidCallback onClosePressed,
}) {
  showLeaveWithoutConsultingDialog.show(
    context: context,
    confirmButtonColor: Colors.white,
    cancelButtonText: 'Edit DOB',
    cancelButtonTextcolor: Colors.white,
    onCancel: () {
      if (showpatientdetails == true) {
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => PatientRegistrationPage(
                      user: user,
                      availableRights: const [],
                      phonenumberfromadv: mobileNo,
                      hopapatient: hopapatient,
                      comeBackForRebooking: {
                        "ScreenName": whichScreen,
                        "patientId": patientId,
                        "ShowButton": (whichScreen == 'Phone_Booking' ||
                                whichScreen == 'Booking_Screen')
                            ? true
                            : false
                      },
                    )));
      } else {
        onClosePressed.call();
        CoreConsts().showCustomSnackBar(
          context: context,
          borderColor: ColorConstants.brightOrange2,
          message: "Option Not Available",
          subMessage: "You do not have access to continue with this option.",
          color: Colors.orangeAccent.shade700,
          duration: 3,
        );
      }
    },
    headerBackgroundColor: ColorConstants.brightOrange2,
    heading: 'Date of Birth Not Defined',
    message: 'Patient’s Date Of Birth is not defined. Please update it to continue.',
    headingTextColor: Colors.white,
    cancelbuttoncolor: ColorConstants.brightOrange2,
    confirmbuttontextcolor: Colors.black,
    confirmButtonText: 'Close',
    onConfirm: () {
      onClosePressed.call();
    },
    onlyshowconfirmbutton: false,
  );
}
