import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/constants/color_consts.dart';
import 'package:http/http.dart' as http;

class CFormSaveController {
  Future<int?> cFormSaveData(
    BuildContext context,
    Map<String, dynamic> patientInfo, {
    String? imageUrl,
  }) async {
    String saveInfoUrl = '${HTTPService.emrBaseURL}/patientportal/RnSave';

    try {
      debugLog(
        'Registration C Form Save controller is == $saveInfoUrl',
      );

      debugLog(
        'Registration C Form Save controller data == '
        '${jsonEncode(patientInfo)}',
      );

      final response = await http.post(
        Uri.parse(saveInfoUrl),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(patientInfo),
      );

      debugLog('response of registration is == ${response.body}');

      if (response.statusCode == 200) {
        // Convert response body to JSON
        final Map<String, dynamic> responseData =
            jsonDecode(response.body);

        // Get patient ID
        final int? patientId =
            responseData['data']?['response']?['patientid'];

        debugLog('C Form patient ID == $patientId');

        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.circleCheck,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.successColor,
            message: "Success",
            subMessage: "Form saved successfully",
            color: ColorConstants.successColor,
            duration: 3,
          );
        }

        return patientId;
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Save Failed !!",
            subMessage: "Failed to save data, please try again.",
            color: Colors.red,
            duration: 3,
          );
        }

        return null;
      }
    } catch (e) {
      debugLog('C Form save error == $e');

      if (e is SocketException) {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.wifi_off,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Network Error",
            subMessage: "Failed to register patient, please try again.",
            color: Colors.red,
            duration: 3,
          );
        }
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.exclamation,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Save Failed",
            subMessage: "There was an issue while saving. Please try again.",
            color: Colors.red,
            duration: 3,
          );
        }
      }
      return null;
    }
  }
}
