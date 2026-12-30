import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;


class BlockPatientSaveController {
  Future<int?> saveBlockData({
    required BuildContext context,
    required int hopapatient,
    required int hosublockingnature,
    required String blocktype	,		//char(1), --'P' permanent ,'T' temporary
    String? blockupto,
    required String blockreason,
    required int blockentryuserid,

  }) async {
    final url = Uri.parse(
        '${HTTPService.emrBaseURL}/patientportal/RnSave');

    final data = {
      "group": {
        "option": "hopapatientblocking1",
        "hopapatient" : hopapatient,
        "hosublockingnature" : hosublockingnature,
        "blocktype" : blocktype,
         "blockupto" : blockupto,
         "blockreason" : blockreason,
         "blockentryuserid" : blockentryuserid,
      }};

    debugLog('Block Patient SCREEN SAVE LINK IS == $url');
      debugLog('Block Patient SCREEN SAVE LINK IS == $data');

    try {
      // showDialog(
      //   context: context,
      //   barrierDismissible: false,
      //   builder: (context) =>const Center(child: CustomProgressIndicator()),
      // );

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json; charset=utf-8',
        },
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body) as Map<String, dynamic>;
        if (responseBody['success'] == true && responseBody['data'] != null) {
          return responseBody['data']['code'] as int?;
        } else {
          if (context.mounted) {
            CoreConsts().showCustomSnackBar(
              leading: FontAwesomeIcons.exclamation,
              context: context,
              showCloseIcon: true,
              borderColor: ColorConstants.brightRed,
              message: 'Save Failed !!',
              subMessage:"Something went wrong while saving the data. Please try again.",
              color: Colors.red,
              duration: 3,
            );
          }
          return null;
        }
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.exclamation,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: 'Save Failed !!',
            subMessage: "Something went wrong while saving the data. Please try again.",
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
                builder: (context) =>
                    const ConnectionLost()), // Replace with your desired screen
          );
        }
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.exclamation,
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
