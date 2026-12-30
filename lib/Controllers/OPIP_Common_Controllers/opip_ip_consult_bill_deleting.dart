import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class IPConsultBillRemovelController {   
  final String _baseUrl =
      '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave';

  // Method to remove bill cards using POST request
  Future<String?> removeipconsultationBills({
    required int code,
    required int? hosuhospital,
    required int? hosufinancialyear,
    required int? sucompany,
    required int? hopacredit,
    required int? cancelUserId,
    required int? hopadoctor,
    required String cancelReason,
    required BuildContext context,
    required String? tabname,
  }) async {
    debugLog(
        'IP Consulting biiling Bill Deleting controller url is  === $_baseUrl');

    try {
      // Constructing the body of the POST request
      final Map<String, dynamic> requestBody = {
        "option": 'flhoenfacilitycancel',
        "data": {
          'code': code,
          'hosuhospital': sucompany,
          'hosufinancialyear': hosufinancialyear,
          'hopadoctor': hopadoctor,
          'hopacredit': hopacredit,
          'canceluserid': cancelUserId,
          'cancelreason': cancelReason,
        }
      };
      debugLog('sending request body is  == $requestBody');

      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json', 
        },
        body: json.encode(requestBody), 
      );
   
      if (response.statusCode == 200) {

        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        if (jsonResponse['success'] == true && jsonResponse['data'] != null) {
          return jsonResponse['data']['code']?.toString(); 
        } else {
          return null; 
        }
      } else {
        return null;
      }
    } catch (e) {
      if (e is SocketException) {
        if (context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    const ConnectionLost()), 
          );
        }
      }
      return null; 
    }
  }
}
