// import 'dart:async';
// import 'dart:convert';
// import 'dart:io';
// import 'package:homes/Global_Widgets/debug_Print.dart';
// import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_advance_refund_model.dart';
// import 'package:homes/Services/Http_Service.dart';
// import 'package:http/http.dart' as http;

// class OpipAdvanceRefundReportTable {
//   Future<AdvanceRefundReportModel?> fetchadvanceRefundReportData({
//     required String selectedFilterCode,
//     required int hopapatint,
//   }) async {
//     try {
//       final apiUrl =
//           "${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpatientadvancerefunddetails $hopapatint,'$selectedFilterCode'";

//      debugLog('api url of advance refund report table  = $apiUrl');
//       final response = await http
//           .get(Uri.parse(apiUrl))
//           .timeout(const Duration(seconds: 30));

//       if (response.statusCode == 200) {
//         final responseBody = json.decode(response.body);
//         return AdvanceRefundReportModel.fromJson(responseBody);
//       } else {
//         return null;
//       }
//     }
//     /// No internet / socket issue
//     on SocketException catch (e) {
//       debugLog('network issue of opip common advance refund report is  = $e');
//       return null;
//     }
//     /// Timeout issue
//     on TimeoutException catch (e) {
//       debugLog('time out issue of opip common advance refund report is  = $e');
//       return null;
//     }
//     /// JSON parsing / other errors
//     catch (e) {
//       return null;
//     }
//   }
// }


import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_advance_refund_model.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:http/http.dart' as http;

class OpipAdvanceRefundReportTable {
  Future<AdvanceRefundReportModel?> fetchadvanceRefundReportData({
    required String selectedFilterCode,
    required String advanceRefundStatus,
    required int hopapatint,
    required BuildContext context, // 🔥 added
  }) async {
    // 🔥 SHOW LOADER
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CustomProgressIndicator(),
      ),
    );
    try {
      final apiUrl = "${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpatientadvancerefunddetails $hopapatint,'$selectedFilterCode','$advanceRefundStatus'";

      debugLog('api url of advance refund report table = $apiUrl');

      final response = await http
          .get(Uri.parse(apiUrl))
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body);
        return AdvanceRefundReportModel.fromJson(responseBody);
      } else {
        debugLog('API error: ${response.statusCode}');
        return null;
      }
    }

    on SocketException catch (e) {
      debugLog('network issue = $e');
      return null;
    }

    on TimeoutException catch (e) {
      debugLog('timeout issue = $e');
      return null;
    }

    catch (e) {
      debugLog('unknown error = $e');
      return null;
    }

    finally {
      // 🔥 CLOSE LOADER
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}