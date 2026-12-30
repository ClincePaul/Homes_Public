import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:homes/Controllers/patintcard_showpatintinfo_controller.dart';
import 'package:homes/Controllers/Registration_Screen_Controllers/Edit_Patientdata_Controller.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/View/Registration_Folder/saving_editedCopy_of_report.dart';
// Future<String?> skipPatientJasperForEdit(
//   String mobileno,
//   int patintid,
//   BuildContext context,
//   LoginModel user,

// ) async {
//   try {
//     final controller = PatientController();

//     final Patient patient = await controller.fetchEditpatientData(
//       patintid,
//       mobileno,
//       context,
//     );

//     // Fetch Jasper PDF after getting patient data
//     final Uint8List? pdfsData = await sendPatientToJasper(
//       patient: patient,
//       context: context,
//       user: user,
//       circularprogressindicator: false,
//     );

//     if (pdfsData != null) {
//       final String fileUri =
//           await storingpdfdatainsystemCache(pdfsData);

//

//       return fileUri;
//     }

//     return null;
//   } catch (e) {
//     CoreConsts().showCustomSnackBar(
//       leading: FontAwesomeIcons.faceSadTear,
//       context: context,
//       message: 'Sorry',
//       subMessage: 'Failed to fetch patient info or generate PDF.',
//       color: ColorConstants.errorColor,
//     );
//     return null;
//   }
// }

Future<Map<String, dynamic>?> skipPatientJasperForEdit(
  String mobileno,
  int hopapatient,
  BuildContext context,
  LoginModel user,
) async {
  try {
    final controller = PatientController();

    final Patient patient = await controller.fetchEditpatientData(
      hopapatient,
      mobileno,
      context,
    );

    final Uint8List? pdfsData = await sendPatientToJasper(
      patient: patient,
      context: context,
      user: user,
      circularprogressindicator: false,
    );

    if (pdfsData != null) {
      final String fileUri = await storingpdfdatainsystemCache(pdfsData);
      return {'fileUri': fileUri, 'pdfData': pdfsData, 'patient': patient};
    }

    return null;
  } catch (e) {
    CoreConsts().showCustomSnackBar(
        context: context,
        message: 'Sorry',
        subMessage:
            'Unable to retrieve the patient report and save the records at this time.',
        color: ColorConstants.errorColor,
        borderColor: ColorConstants.errorColor);
    return null;
  }
}
