import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;


class ConsultationDeletionController {


  final String _baseUrl =
      '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave';


  Future<String?> removeconsultation({
    required int? hocoregistration,
    required int? hosuhospital,
    required int? hosufinancialyear,
    required int? sucompany,
    required String? hopadoctor,
    required int? hopapatient,
    required int? cancelUserId,
    required double?  refundamount,
    required String cancelStatus,
    required int? hopacredit,
    required String cancelReason,
    required BuildContext context,
  }) async {

    debugLog('conultation Bill Deleting controller url is  === $_baseUrl');

    try {
      // Constructing the body of the POST request
      final Map<String, dynamic> requestBody = {
        "option": "flhocoregistration3",
        "data": {
          //'hosuhospital': hosuhospital,
           'hosuhospital': sucompany,
          'hosufinancialyear': hosufinancialyear,
       
          'hopapatient': hopapatient,
          'hocoregistration': hocoregistration,
          'hopacredit': hopacredit,
          'hopadoctor': hopadoctor,
          'cancelstatus': cancelStatus,
          'canceluserid': cancelUserId,
          'cancelreason': cancelReason,
          'refundamount': refundamount,
        }
      };

      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json', // We are sending JSON
        },
        body: json.encode(requestBody), // Encoding the body to JSON
      );

     debugLog('Request URL: ${response.request?.url}');

      if (response.statusCode == 200) {
       
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        
        if (jsonResponse['success'] == true && jsonResponse['data'] != null) {
          // Return the 'code' field from the response as a string
          return jsonResponse['data']['code']?.toString(); // Return as String?
        } else {
          return null; // Return null if no valid data
        }
      } else {
        return null; // Return null if request failed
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
      } else {
      
      }
      return null; // Return null on error
    }
  }
}
