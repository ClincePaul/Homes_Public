import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class PostponeSaveController {
  Future<Map<String, dynamic>?> postponeSaving(
      {required BuildContext context,
      required int suuser,
      required int hosuconsultant,
      required List<Map<String, dynamic>> postponeData}) async {
    final saveUrl = '${HTTPService.emrBaseURL}/patientportal/RnSave';

    /// Build final request body
    final data = {
      "group": {
        "option": "flhocobookingtokenpostpone1V2",
        "suuser": suuser,
        "hosuconsultant": hosuconsultant,
        "dataArray": postponeData,
      }
    };

    debugLog('global POSTPONE SAVE URL == $saveUrl');
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CustomProgressIndicator()),
      );

      final response = await http.post(
        Uri.parse(saveUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(data),
      );
      if (context.mounted) Navigator.pop(context);

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
     
        if (responseBody['success'] == true && responseBody['data'] != null) {
          return responseBody['data']; // return actual API data
        } else {
          _showError(context);
          return null;
        }
      } else {
        _showError(context);
        return null;
      }
    } catch (e) {
      if (context.mounted) Navigator.pop(context);

      if (e is SocketException) {
        _showError(context, connectionIssue: true);
      } else {
        _showError(context);
      }
      return null;
    }
  }

  // Common error snackbar
  void _showError(BuildContext context, {bool connectionIssue = false}) {
    if (!context.mounted) return;
    CoreConsts().showCustomSnackBar(
      leading: connectionIssue ? Icons.wifi_off : FontAwesomeIcons.exclamation,
      context: context,
      borderColor: ColorConstants.brightRed,
      message: 'Save Failed !!',
      subMessage: connectionIssue
          ? "Unable to connect. Please check your network and try again."
          : "Something went wrong while saving the data. Please try again.",
      color: Colors.red,
      duration: 3,
    );
  }
}
