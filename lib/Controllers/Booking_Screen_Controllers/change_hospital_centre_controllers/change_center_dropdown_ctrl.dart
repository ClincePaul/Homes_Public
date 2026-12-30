import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Booking_Screen_Models/chnage_hospital_centre_models/chnage_centre_model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/constants/color_consts.dart';
import 'package:http/http.dart' as http;

class HospitalController {
  static Future<List<HospitalCentreModel>> fetchHospitals({
    required BuildContext context,
  }) async {
    try {
       showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) =>const Center(child: CustomProgressIndicator()),
      );
      String apiurl = '${HTTPService.emrBaseURL}/flcommon/common/flhosuavilablehospital';
      
      debugLog('api url of chnage hospital centre is  = $apiurl');
      final response = await http
          .get(
            Uri.parse(
              apiurl,
            ),
          )
          .timeout(const Duration(seconds: 45));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        final hospitalResponse =
            HospitalCentreResponse.fromJson(jsonData);

        return hospitalResponse.data.hospitals;
      }

      if (context.mounted) {
        showSnackBar(
          context: context,
          mainMessage: 'Server Error',
          subMessage:
              'Unable to fetch hospital centres. Please try again later.',
        );
      }

      return [];
    }

    on SocketException {
      if (context.mounted) {
        showSnackBar(
          context: context,
          mainMessage: 'Network Error',
          subMessage:
              'No internet connection. Please check your network.',
        );
      }

      return [];
    }

    on TimeoutException {
      if (context.mounted) {
        showSnackBar(
          context: context,
          mainMessage: 'Request Timed Out',
          subMessage:
              'The server took too long to respond. Please try again.',
        );
      }

      return [];
    }

    on FormatException {
      if (context.mounted) {
        showSnackBar(
          context: context,
          mainMessage: 'Invalid Response',
          subMessage:
              'Received an unexpected response from the server.',
        );
      }

      return [];
    }

    catch (e) {
      if (context.mounted) {
        showSnackBar(
          context: context,
          mainMessage: 'Something Went Wrong',
          subMessage:
              'An unexpected error occurred. Please try again.',
        );
      }

      debugPrint('HospitalController Error: $e');
      return [];
    }finally {
      // Ensure the dialog is closed
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }

  static void showSnackBar({
    required BuildContext context,
    required String mainMessage,
    required String subMessage,
  }) {
    CoreConsts().showCustomSnackBar(
      context: context,
      showCloseIcon: true,
      borderColor: ColorConstants.brightOrange,
      message: mainMessage,
      subMessage: subMessage,
      color: ColorConstants.brightOrange,
      duration: 3,
    );
  }
}