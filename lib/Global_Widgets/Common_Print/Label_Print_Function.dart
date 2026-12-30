import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/printer_controllers/label_printer_folder/label_zpl.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';

// Future<void> printRegistrationLabelspdf({
//   required BuildContext context,
//   required int hopapatient,
// }) async {
//   final controller1 = RegistrationlabelControllerpdf();
//   final controller2 = Registrationlabel2Controllerpdf();

//   try {
//     // Fetch both label PDFs simultaneously (efficient)
//     final results = await Future.wait([
//       controller1.fetchRegistrationlabelPdf(
//         patientId:hopapatient,
//         context: context,
//       ),
//       controller2.fetchRegistrationlabel2Pdf(
//         patientId: hopapatient,
//         context: context,
//       ),
//     ]);

//     if (!context.mounted) return;

//     final pdf1 = results[0];
//     final pdf2 = results[1];

//     if (pdf1 != null) {
//       await printallPdf(
//        pdfData:pdf1,
//        context:context,
//        targetPrinterName:HTTPService.labelPrinter,
//        mobilePrinter:HTTPService.mobilePrinter,
//        labelPrinter: true
//       );
//     }

//     // Add a small delay to ensure the printer buffer clears
//     await Future.delayed(const Duration(milliseconds: 300));

//     if (pdf2 != null) {
//       await printallPdf(
//        pdfData:pdf2,
//        context:context,
//        targetPrinterName:HTTPService.labelPrinter,
//        mobilePrinter:HTTPService.mobilePrinter
//       );
//     }
//   } catch (e, stackTrace) {
//     debugLog("Error printing registration labels: $e\n$stackTrace");

//     if (context.mounted) {
//       CoreConsts().showCustomSnackBar(
//         leading: FontAwesomeIcons.exclamation,
//         context: context,
//         showCloseIcon: true,
//         borderColor: ColorConstants.brightOrange2,
//         message: "Unable to print registration label",
//         subMessage:
//             "Oops! Something went wrong while printing the registration label.",
//         color: Colors.orangeAccent.shade700,
//         duration: 3,
//       );
//     }
//   }
// }

//-----------------------------------label printer zpl code-------------------------------------------//

Future<void> printRegistrationLabelszpl({
  required BuildContext context,
  required int hopapatient,
}) async {
  final controller = LabelPrinterControllerzpl();
  try {
    final labelData = await controller.fetchLabelElements(
        context, hopapatient, HTTPService.labelPrinter);

    if (!context.mounted) return;

    if (labelData != null) {
      await printallPdf(
        pdfData: Uint8List(0), // ✅ empty since no PDF
        context: context,
        targetPrinterName: HTTPService.labelPrinter,
        mobilePrinter: HTTPService.labelPrinter,
        labelPrinter: true,
        cardprinter: false,
        labelCardProperties: labelData, // ✅ PASS JSON HERE
      );
    } else {
      debugLog("Label data is null");
    }
  } catch (e, stackTrace) {
    debugLog("Error printing registration labels: $e\n$stackTrace");

    if (context.mounted) {
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.exclamation,
        context: context,
        showCloseIcon: true,
        borderColor: ColorConstants.brightOrange2,
        message: "Unable to print registration label",
        subMessage:
            "Oops! Something went wrong while printing the registration label.",
        color: Colors.orangeAccent.shade700,
        duration: 3,
      );
    }
  }
}
