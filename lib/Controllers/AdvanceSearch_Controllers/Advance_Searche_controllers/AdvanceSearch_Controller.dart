import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class PatientSearchController {
  static String url =
      // "${HTTPService().emrBaseURL}/flcommon/common/${HTTPService().advancesearchdatabasename}.rnsusearchlayout";
        "${HTTPService.emrBaseURL}/flcommon/common/rnsusearchlayout";

  Future<PatientSearchModel> fetchPatientSearchData(
      int value, BuildContext context) async {
    String fullUrl = '$url $value';

    debugLog('advance search screen url is ======  =====   ===== $fullUrl');
    try {
        showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) =>const Center(child: CustomProgressIndicator()));
      // final response = await http.get(Uri.parse('$url $value'));
      final response = await http.get(Uri.parse(fullUrl));
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        return PatientSearchModel.fromJson(jsonResponse);
      } else {
        throw Exception(
            'Failed to load data with status code ${response.statusCode}');
      }
    } catch (e) {
      if (e is SocketException) {
        if (context.mounted) {
          // Navigate to another screen directly
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                   const ConnectionLost()), // Replace with your desired screen
          );
          //  throw Exception('Error in advance search data: $e');
        }
      } else {
        Navigator.pop(context);
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.save,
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
      //return null;

      throw Exception('Error fetching data: $e');
    }finally {
    if (context.mounted && Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }
  }
}