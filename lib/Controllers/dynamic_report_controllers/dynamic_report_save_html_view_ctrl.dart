import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/dynamic_report_models/dynamic_html_report_model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/constants/color_consts.dart';
import 'package:http/http.dart' as http;

class DynamicReportSaveHtmlView {
  Future<DynamicHTMLReportModel?> subitDynamicReportSaveData({
    required BuildContext context,
    required List<Map<String, dynamic>>? reportJsonData,
    required String? patientId,
    required String hosuReportName,
    required int hosuReport, 
  }) async {
    final url = Uri.parse(
      '${HTTPService.emrBaseURL}/emrsaveresponse/RnResponse',
    );

    debugLog('Ip consultation SAVE CONTROLLER url === $url');

    final data = {
      "groups": {
        "procedurename": "flhopapatientappointementchart",
        "hosureport":hosuReport,
        "patientid" :patientId,
        "hosureportname" :hosuReportName,
        "detail": reportJsonData ?? [],
      }
    };

    debugLog('Dynamic Report HTML Saving data === ${jsonEncode(data)}');

    try {
      /// SHOW LOADER
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CustomProgressIndicator(),
        ),
      );

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json; charset=utf-8',
        },
        body: jsonEncode(data),
      );

      // debugLog('HTTP Status Code: ${response.statusCode}');
      // debugLog('HTTP Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body) as Map<String, dynamic>;

        // debugLog('Decoded Response === $responseBody');

        if (responseBody['success'] == true) {
          return DynamicHTMLReportModel.fromJson(
            responseBody,
          );
        } else {
          // debugLog(
          //   'API returned success false === $responseBody',
          // );

          if (context.mounted) {
            CoreConsts().showCustomSnackBar(
              leading: Icons.error_outline,
              context: context,
              showCloseIcon: true,
              borderColor: ColorConstants.brightRed,
              message: "Failed to Generate Report",
              subMessage: responseBody['message'] ??
                  "Something went wrong. Please try again.",
              color: Colors.red,
              duration: 3,
            );
          }

          return null;
        }
      } else {
        // debugLog(
        //   'Request failed with status: ${response.statusCode}',
        // );

        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.error_outline,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Server Error",
            subMessage:
                "Unable to process the request right now. Please try again later.",
            color: Colors.red,
            duration: 3,
          );
        }

        return null;
      }
    } on SocketException {
      // debugLog('No Internet Connection');

      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.wifi_off,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Network Error",
          subMessage:
              "No internet connection found. Please check your connection and try again.",
          color: Colors.red,
          duration: 3,
        );
      }

      return null;
    } catch (e) {
      // debugLog('Exception occurred: $e');
      // debugLog('Stack trace: $stackTrace');

      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.error_outline,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Unexpected Error",
          subMessage: "Something unexpected happened. Please try again.",
          color: Colors.red,
          duration: 3,
        );
      }

      return null;
    } finally {
      /// CLOSE LOADER SAFELY
      if (context.mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
