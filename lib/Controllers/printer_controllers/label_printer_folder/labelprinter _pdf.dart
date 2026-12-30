// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:homes/Global_Widgets/debug_Print.dart';
// import 'package:homes/Global_Widgets/notifications/core_consts.dart';
// import 'package:homes/Services/Http_Service.dart' show HTTPService;
// import 'package:homes/constants/color_consts.dart';
// import 'package:http/http.dart' as http;

// // ---------------------------------------label printer 1 ---------------------------------------//

// class RegistrationlabelControllerpdf {
//   final String baseUrl =
//       '${HTTPService.emrBaseURL}/jremr/jrcommonreport/fldsregistrationcardlabelprinter';

 
//   Future<Uint8List?> fetchRegistrationlabelPdf({
//     required int patientId,
//     required BuildContext context,
//   }) async {
//     final url = '$baseUrl($patientId)/0/RegistrationLabel';

//     debugLog('labl url is  == $url');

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
//           message: "Unable to load label printer.",
//           subMessage: "Oops! Something went wrong while loading the label printer.",
//           color: Colors.orangeAccent.shade700,
//           duration: 3,
//         );
//         return null;
//       }
//     } catch (e) {
//       CoreConsts().showCustomSnackBar(
//         leading: FontAwesomeIcons.exclamation,
//         context: context,
//         showCloseIcon: true,
//         borderColor: ColorConstants.brightOrange2,
//         message: "Unable to load label printer.",
//         subMessage: "Oops! Something went wrong while loading the label printer.",
//         color: Colors.orangeAccent.shade700,
//         duration: 3,
//       );
//       return null;
//     }
//   }
// }







// // // ---------------------------------------label printer 2 ---------------------------------------//

// class Registrationlabel2Controllerpdf {
//   final String baseUrl =
//       '${HTTPService.emrBaseURL}/jremr/jrcommonreport/fldsregistrationcardlabelprinter';

 
//   Future<Uint8List?> fetchRegistrationlabel2Pdf({
//     required int patientId,
//     required BuildContext context,
//   }) async {
//     final url = '$baseUrl($patientId)/0/registrationlabelnew';

//      debugLog('label printer 2 url is  == $url');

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
//           message: "Unable to load label printer.",
//           subMessage: "Oops! Something went wrong while loading the label printer.",
//           color: Colors.orangeAccent.shade700,
//           duration: 3,
//         );
//         return null;
//       }
//     } catch (e) {
//       CoreConsts().showCustomSnackBar(
//         leading: FontAwesomeIcons.exclamation,
//         context: context,
//         showCloseIcon: true,
//         borderColor: ColorConstants.brightOrange2,
//         message: "Unable to load label printer.",
//         subMessage: "Oops! Something went wrong while loading the label printer.",
//         color: Colors.orangeAccent.shade700,
//         duration: 3,
//       );
//       return null;
//     }
//   }
// }
