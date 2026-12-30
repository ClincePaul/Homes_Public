// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:homes/Global_Widgets/debug_Print.dart';
// import 'package:homes/Global_Widgets/notifications/core_consts.dart';
// import 'package:homes/Services/Http_Service.dart' show HTTPService;
// import 'package:homes/constants/color_consts.dart';
// import 'package:http/http.dart' as http;

// //hr im
// class RegistrationCardController {
//   final String baseUrl =
//       '${HTTPService.emrBaseURL}/jremr/jrcommonreport/fldsregistrationcardlabelprinter';

//   Future<Uint8List?> fetchRegistrationCardPdf({
//     required int patientId,
//     required BuildContext context,
//   }) async {
//     final url = '$baseUrl($patientId)/0/RegistrationCard';
//      debugLog('card printr url is  = $url');

//     try {
//       final response = await http.get(Uri.parse(url));

//       if (response.statusCode == 200) {
//         return response.bodyBytes;
//       } else {
//         CoreConsts().showCustomSnackBar(
//           leading: FontAwesomeIcons.exclamation,
//           context: context,
//           showCloseIcon: true,
//           borderColor: ColorConstants.brightOrange2,
//           message: "Unable to load the PDF file.",
//           subMessage: "Oops! Something went wrong while loading the PDF.",
//           color: Colors.orangeAccent.shade700,
//           duration: 4,
//         );
//         return null;
//       }
//     } catch (e) {
//       CoreConsts().showCustomSnackBar(
//         leading: FontAwesomeIcons.exclamation,
//         context: context,
//         showCloseIcon: true,
//         borderColor: ColorConstants.brightOrange2,
//         message: "Unable to load the PDF file.",
//         subMessage: "Oops! Something went wrong while loading the PDF.",
//         color: Colors.orangeAccent.shade700,
//         duration: 4,
//       );
//       return null;
//     }
//   }
// }
