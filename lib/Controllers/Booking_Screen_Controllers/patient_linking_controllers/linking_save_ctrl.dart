import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

// 122.15.161.229:9494
class PatientLinkedDataSveController {
  Future<int?> saveLinkedData({
    required BuildContext context,
    required int hosuhospital,
    required int hospitalFromHopapatient,
    required int hospitalToHopapatient,
  }) async {
    final url = Uri.parse(
        '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave');

    final data = {
      "option": "flpatientlinkcheck1", //floutpatient1
      "data": {
        "linkinghopapatientfrom": hospitalFromHopapatient,
        "hosuhospital": hosuhospital,
        "linkinghopapatientto": hospitalToHopapatient,
      }
    };

    log(jsonEncode(data.toString()));

    debugLog('Linked Data Sve Url is  === $url');

    try {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(child: CustomProgressIndicator()));

      final response = await http.post(
        url,
        headers: {
          // 'Content-Type': 'application/json',
          'Content-Type': 'application/json; charset=utf-8'
        },
        body: jsonEncode(data),
      );
      debugLog('response body is  = ${response.body}');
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
      if (e is SocketException) {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.wifi_off,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Network Error ",
            subMessage:
                "No internet connection was found. Check your connection or try again",
            color: Colors.red,
            duration: 3,
          );
        }
      } else {}
      return null;
    } finally {
      if (context.mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
