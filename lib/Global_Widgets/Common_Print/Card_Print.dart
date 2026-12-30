import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Controllers/printer_controllers/card_printer_folder/card_zpl.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/Controllers/printer_controllers/common_printing_function.dart';

// Future<void> printRegistrationCard({
//   required BuildContext context,
//   required dynamic hopapatient,
// }) async {
//   final controller = RegistrationCardController();

//   try {
//     final pdfData = await controller.fetchRegistrationCardPdf(
//       patientId: hopapatient ?? 0,
//       context: context,
//     );

//     if (!context.mounted) return;

//     if (pdfData != null) {
//       await printallPdf(
//        pdfData:pdfData,
//        context:context,
//        targetPrinterName:HTTPService.cardPrinter,
//        mobilePrinter:HTTPService.mobilePrinter);
//     } else {
//       CoreConsts().showCustomSnackBar(
//         leading: FontAwesomeIcons.exclamation,
//         context: context,
//         showCloseIcon: true,
//         borderColor: ColorConstants.brightOrange2,
//         message: "Unable to print card",
//         subMessage: "No card data available to print.",
//         color: Colors.orangeAccent.shade700,
//         duration: 3,
//       );
//     }
//   } catch (e, stackTrace) {
//     debugLog("Error printing registration card: $e\n$stackTrace");

//     if (context.mounted) {
//       CoreConsts().showCustomSnackBar(
//         leading: FontAwesomeIcons.exclamation,
//         context: context,
//         showCloseIcon: true,
//         borderColor: ColorConstants.brightOrange2,
//         message: "Card printing failed",
//         subMessage: "Something went wrong while printing the card.",
//         color: Colors.orangeAccent.shade700,
//         duration: 3,
//       );
//     }
//   }
// }


Future<void> printRegistrationCard({
  required BuildContext context,
  required int hopapatient,
}) async {
  final controller = CardPrinterController();

  try {
    final cardData = await controller.fetchcardElements(
        context, hopapatient, HTTPService.cardPrinter);
    if (!context.mounted) return;

    if (cardData != null) {
      await printallPdf(
        pdfData: Uint8List(0), // ✅ empty since no PDF
        context: context,
        targetPrinterName: HTTPService.cardPrinter,
        mobilePrinter: HTTPService.cardPrinter,
        labelPrinter: false,
        cardprinter: true,
        labelCardProperties: cardData, // ✅ PASS JSON HERE
      );
    } else {
      debugLog("card data is null");
    }
  } catch (e, stackTrace) {
    debugLog("Error printing registration card: $e\n$stackTrace");

    if (context.mounted) {
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.exclamation,
        context: context,
        showCloseIcon: true,
        borderColor: ColorConstants.brightOrange2,
        message: "Unable to print registration card",
        subMessage:"Oops! Something went wrong while printing the registration Card.",
        color: Colors.orangeAccent.shade700,
        duration: 3,
      );
    }
  }
}
