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

// class RefundSaveController {
//   // Utility function to parse amount or return 0 if parsing fails
//   double parseAmount(String amount) => double.tryParse(amount) ?? 0.0;

//   Future<int?> submitRefundReceiptData({
//     required BuildContext context,
//     required Map<String,dynamic> responseJsonData,
//     // Corresponds to inpatientno in DB
//     // Not mapped to DB columns
//   }) async {

//     String formattedVoucherDate = '';

//     final url = Uri.parse(
//         '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave');

//       debugLog('REFUND SAVE CONTROLLER IS  == $url');

//     // Prepare data for submission with proper mapping
//     final data = {
//       "option": "flhocorefund1",
//       "data": {
// //----------------------------------------------------section one --------------------------------------------//
//         // "voucherdate": voucherdate,
//         "voucherdate": formattedVoucherDate,
//         "voucherno": voucherno,
// //-----------------------------------------------------section 2----------------------------------------------//
//         "hopapatient": hopapatient, // hopapatient in DB
//         "patientname": name, // patientname in DB
//         "patientdetails": details, // patientdetails in DB
//         "age": age, // age in DB
//         "sex": sex, // sex in DB
//         "doctorname": doctor,
//         "clinicalunitname": clinicalunitname,
// //------------------------------------------------------------section 3-----------------------------------------//
//         "inpatientno": ipNo,
//         "wardname": Ward,
//         "bedcategoryname": bedcatg,
//         "bedno	": bedno,
// //--------------------------------------------------------------section 4---------------------------------------//
//         "hosudepartment": hosuDepartment, // Dummy value, adjust accordingly
//         "hosusubdepartment":
//             hosuSubDepartment, // Dummy value, adjust accordingly
//         "hosuinvestigation": hosuInvestigation,
//         "paidto": refundto,
//         "refundamount": refundamount,
//         //"hocoadvance": advanceamount ?? '',
//         "hocoadvance": hocoadvance,
//         "remarks": remarks,
//         //------------------------------------------------additional datas below-------------------------------------------//
//         "flag": 1,
//         "hopaprovisional": 0,
//         "hocorefund": hocorefund,
//         "hosufinancialyear":
//             hosufinancialyear, // Dummy value, adjust accordingly
//         "transactionno": transactionno,
//         "entryuserid": entryuserid, // Dummy value, adjust accordingly
//         "code": codes,
//         // "hosuhospital": hosuhospital,
//          "hosuhospital": sucompany,
//         "advancetype": advancetype,
//         "accountdate": accountdate,
//       }
//     };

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
//               leading: FontAwesomeIcons.save,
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
//             leading: FontAwesomeIcons.save,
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
//             leading: FontAwesomeIcons.save,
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
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class RefundSaveController {
  Future<int?> submitRefundReceiptData({
    required BuildContext context,
    required Map<String, dynamic> responseJsonData,
  }) async {
    final url = Uri.parse(
        '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave');

    debugLog('REFUND SAVE CONTROLLER IS  == $url');

    final sendingData = {"option": "flhocorefund1", "data": responseJsonData};
    debugLog('sending body of refund save  == $sendingData');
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
          if (context.mounted) {
            CoreConsts().showCustomSnackBar(
              leading:Icons.close,
              context: context,
              showCloseIcon: true,
              borderColor: ColorConstants.brightRed,
              message: 'Save Failed !!',
              subMessage:
                  "Something went wrong while saving the data. Please try again.",
              color: Colors.red,
              duration: 3,
            );
          }
          return null;
        }
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading:Icons.close,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: 'Save Failed !!',
            subMessage:
                "Something went wrong while saving the data. Please try again.",
            color: Colors.red,
            duration: 3,
          );
        }
        return null;
      }
    } catch (e) {
      if (e is SocketException) {
        if (context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const ConnectionLost(),
            ),
          );
        }
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading:Icons.close,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: 'Save Failed !!',
            subMessage:
                "Unable to save the data. Please check your connection and attempt again.",
            color: Colors.red,
            duration: 3,
          );
        }
      }
      return null;
    }
  }
}
