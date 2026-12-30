// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
// import 'package:homes/Global_Widgets/debug_Print.dart';
// import 'package:homes/constants/color_consts.dart';
// import 'package:homes/Global_Widgets/notifications/core_consts.dart';
// import 'package:homes/Services/Http_Service.dart' show HTTPService;
// import 'package:homes/View/connectionlost_Screen.dart';
// import 'package:http/http.dart' as http;
// import 'package:intl/intl.dart';

// class AdvanceReceiptSaveController {
//   double parseAmount(String amount) => double.tryParse(amount) ?? 0.0;

//   Future<int?> submitAdvanceReceiptData({
//     required int patientId, // Corresponds to hopapatient in DB
//     required String particular, // Corresponds to patientdetails in DB
//     required int courses, // Corresponds to noofcourses in DB
//     required double amount, // Corresponds to advanceamount in DB
//     required String received, // Corresponds to receivedfrom in DB
//     required String remarks, // Corresponds to remarks in DB
//     required int receiptNo, // Corresponds to receiptno in DB
//     required String advanceType, // Corresponds to advancetype in DB
//     required String rcptDate, // Corresponds to receiptdate in DB
//     required String name, // Corresponds to patientname in DB
//     required int age, // Corresponds to age in DB
//     required String sex, // Corresponds to sex in DB
//     required String details, // Corresponds to patientdetails in DB
//     required String doctor, // Not mapped to DB columns

//     required String ipNo,
//     required int hosuInvestigation,
//     required int hosuDepartment,
//     required int hosuSubDepartment,
//     required int codes,
//     required int hosuhospital,
//     required int hosufinancialyear,
//     required int sucompany,
//     required int hopapatient,
//     required int transactionno,
//     required int entryuserid,
//     required BuildContext context,
//     // required bool isOverlayVisible,

//     // Corresponds to inpatientno in DB
//     // Not mapped to DB columns
//   }) async {

//     String formattedreceiptDate = '';
//     try {
//       // Adjust the format to match the incoming voucherdate format with 'T' separator
//       DateTime parsedVoucherDate =
//           DateFormat('dd-MM-yyyyTHH:mm:ss').parse(rcptDate);

//       // Now format it to the desired output format (yyyy-MM-ddTHH:mm:ss)
//       formattedreceiptDate =
//           DateFormat('yyyy-MM-ddTHH:mm:ss').format(parsedVoucherDate);
//     } catch (e) {
//       //
//     }

//     final url = Uri.parse(
//         '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave');

//     final data = {
//       "option": "fladvance1",
//       "data": {
//         "code": codes, // code in DB
//        "hosuhospital": sucompany, // Dummy value, adjust accordingly
//        //"hosuhospital": hosuhospital,
//         "hosufinancialyear":
//             hosufinancialyear, // Dummy value, adjust accordingly

//         "hopapatient": hopapatient, // hopapatient in DB
//         "inpatientno": ipNo, // inpatientno in DB
//         "transactionno": transactionno,

//         "hosudepartment": hosuDepartment, // Dummy value, adjust accordingly
//         "hosusubdepartment":
//             hosuSubDepartment, // Dummy value, adjust accordingly
//         "hosuinvestigation": hosuInvestigation,

//         "advancetype": advanceType,
//         "receiptno": receiptNo,
//         // "receiptdate": rcptDate ?? '',
//         "receiptdate": formattedreceiptDate,
//         //"accountdate": rcptDate ??'', // accountdate in DB (same as receiptdate for now)//it is a dummy value
//         "accountdate": formattedreceiptDate,
//         "patientname": name, // patientname in DB
//         "patientdetails": details, // patientdetails in DB
//         "age": age, // age in DB
//         "sex": sex, // sex in DB
//         "advanceamount": amount, // advanceamount in DB
//         "entryuserid": entryuserid, // Dummy value, adjust accordingly
//         "remarks": remarks, // remarks in DB
//         "flag": 1, // Dummy value, adjust accordingly
//         "hopaprovisional": 0, // Dummy value, adjust accordingly
//         "noofcourses": courses, // noofcourses in DB
//         "receivedfrom": received, // receivedfrom in DB
//       }
//     };

//     debugLog('ADVANCE FUND SCREEN SAVE LINK IS == $url');

//     try {
//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (context) =>const Center(child: CustomProgressIndicator()),
//       );

//       final response = await http.post(
//         url,
//         headers: {
//           'Content-Type': 'application/json; charset=utf-8',
//         },
//         body: jsonEncode(data),
//       );

//       if (response.statusCode == 200) {

//         final responseBody = jsonDecode(response.body) as Map<String, dynamic>;

//         Navigator.pop(context);
//         if (responseBody['success'] == true && responseBody['data'] != null) {

//           return responseBody['data']['code'] as int?;
//         } else {
//           Navigator.pop(context);
//           if (context.mounted) {
//             CoreConsts().showCustomSnackBar(
//               leading: FontAwesomeIcons.exclamation,
//               context: context,
//               showCloseIcon: true,
//               borderColor: ColorConstants.brightRed,
//               message: 'Save Failed !!',
//               subMessage:
//                   "Something went wrong while saving the data. Please try again.",
//               color: Colors.red,
//               duration: 3,
//             );
//           }
//           return null;
//         }
//       } else {
//         Navigator.pop(context);
//         if (context.mounted) {
//           CoreConsts().showCustomSnackBar(
//             leading: FontAwesomeIcons.exclamation,
//             context: context,
//             showCloseIcon: true,
//             borderColor: ColorConstants.brightRed,
//             message: 'Save Failed !!',
//             subMessage:
//                 "Something went wrong while saving the data. Please try again.",
//             color: Colors.red,
//             duration: 3,
//           );
//         }
//         return null;
//       }
//     } catch (e) {

//       if (e is SocketException) {
//         if (context.mounted) {
//           // Navigate to another screen directly
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//                 builder: (context) =>
//                    const ConnectionLost()), // Replace with your desired screen
//           );
//         }
//       } else {
//         Navigator.pop(context);
//         if (context.mounted) {
//           CoreConsts().showCustomSnackBar(
//             leading:FontAwesomeIcons.exclamation,
//             context: context,
//             showCloseIcon: true,
//             borderColor: ColorConstants.brightRed,
//             message: 'Save Failed !!',
//             subMessage:
//                 "Unable to save the data. Please check your connection and attempt again.",
//             color: Colors.red,
//             duration: 3,
//           );
//         }
//       }
//       return null;
//     }
//   }
// }

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

// 122.15.161.229:9494
class AdvanceSaveController {
  Future<int?> advanceSaving({
    required BuildContext context,
    required Map<String, dynamic> sendingData,
  }) async {
    final url = Uri.parse(
        '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave');

    debugLog('ADVANCE SAVE CONTROLLER URL IS  === $url');

    debugLog('ADVANCE sending data is  === $sendingData');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json; charset=utf-8',
        },
        body: jsonEncode(sendingData),
      );
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body) as Map<String, dynamic>;

        if (responseBody['success'] == true && responseBody['data'] != null) {
          return responseBody['data']['code'] as int?;
        } else {
          return null;
        }
      } else {
        return null;
      }
    } catch (e) {
      if (e is SocketException && context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.wifi_off,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Network Error",
          subMessage:
              "No internet connection was found. Check your connection or try again",
          color: Colors.red,
          duration: 3,
        );
      }
      return null;
    }
  }
}
