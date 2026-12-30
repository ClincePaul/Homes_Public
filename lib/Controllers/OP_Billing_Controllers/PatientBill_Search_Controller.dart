// this is the first url of op billing screen for feetching patieent dats --------------------------------- //

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_screen.dart';
import 'package:http/http.dart' as http;

class PatientInfoBillingController {
  Future<List<PatientBillingCardModel>> fetchPatientInfo(
      int pid, BuildContext context) async {
    final url =
        '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdwhocooutpatient1%20$pid';
  
    try {
  
      debugLog('OP bill Patient billing search controller is  ===  $url');
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        final List<dynamic> jsonData = jsonResponse['data']['data'] ?? [];
       
        if (jsonData.isNotEmpty) {
          return jsonData
              .map((json) => PatientBillingCardModel.fromJson(json))
              .toList();
        } else {
          if (context.mounted) {
            CoreConsts().showCustomSnackBar(
              leading: FontAwesomeIcons.userTie,
              context: context,
              showCloseIcon: true,
              borderColor: ColorConstants.brightRed,
              message: "Patient Not Found ",
              subMessage: "Try searching for a new ID or register.",
              color: Colors.red,
              duration: 3,
            );
          }
          return [];
        }
      } else {
        return [];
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
        }
      } 
      return [];
    }
  }
}



