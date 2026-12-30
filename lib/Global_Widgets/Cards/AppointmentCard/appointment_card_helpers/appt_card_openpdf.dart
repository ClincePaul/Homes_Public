import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:homes/Controllers/Booking_Screen_Controllers/Appointment_Print_Controller.dart';
import 'package:homes/Global_Widgets/Common_Print/Common_Print_Screen.dart';
import 'package:homes/Models/Login_Screen_Model.dart';

void loadAndOpenPdf(
  BuildContext context,
  int hosuregistration,
  int hocobooking,
  LoginModel user,
) async {
  try {
    Uint8List pdfData = await fetchAppointmentbillPdf(
      context,
      hocobooking,
      hosuregistration, // Your hocoregistartion ID
    );

    if (context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => InpatientAdvanceReceiptPrintScreen(
            pdfData: pdfData,
            user: user,
            location: 'consultation', // or 'Advance', 'Refund', etc.
            printAutomaticallyFromInitState: false,
          ),
        ),
      );
    }
  } catch (e) {
    // Optionally show a snackbar
  }
}
