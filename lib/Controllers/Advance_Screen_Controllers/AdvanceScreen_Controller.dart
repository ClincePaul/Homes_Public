// controller/advance_controller.dart
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Advance_Models/Advance_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class AdvanceController {
  Future<AdvanceReceiptResponse?> fetchAdvanceReceipt(
      String refNo, String patientId, BuildContext context) async {
    String apiUrl =
        '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdwhocoadvanceip%20$refNo,$patientId';

    debugLog('Advance fund  patient details search Controller url is  === : ${apiUrl}');

    try {
      final response = await http.get(Uri.parse(apiUrl));
       debugLog('Advance fund Controller Response Body: ${response.body}');
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        return AdvanceReceiptResponse.fromJson(responseData);
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      if (e is SocketException) {
        if (context.mounted) {
          // Navigate to another screen directly
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    ConnectionLost()), // Replace with your desired screen
          );
        }
      }
      return null;
    }
  }
}
