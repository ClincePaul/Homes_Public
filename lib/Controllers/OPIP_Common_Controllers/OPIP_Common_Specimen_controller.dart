import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;
 
class SpecimenController {
  static String url =
      "${HTTPService.emrBaseURL}/flcommon/common/flhoenspecimencollectioncheck";
 
  Future<Map<String, dynamic>> fetchPatientSpecimenData(
      int hoPaPatient, int hoenRequisition,String billtype, BuildContext context) async {
    String fullUrl = '$url $hoPaPatient,$hoenRequisition,$billtype';
 
    debugLog('advance search screen url is ======  =====   ===== $fullUrl');
 
    try {
      // final response = await http.get(Uri.parse('$url $value'));
      final response = await http.get(Uri.parse(fullUrl));
 
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        log(jsonResponse.toString());
        return jsonResponse['data'];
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
      throw Exception('Error fetching data: $e');
    }
  }
}