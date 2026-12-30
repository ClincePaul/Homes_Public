import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/Models/Due_Models/Due_Search_Model.dart';
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class DuePatientSearchController {
  // Function to fetch advance receipt data from the API
  Future<PatientDetailsResponse?> fetchDueReceipt(
      int type, String patientId, BuildContext context) async {
    // Construct the URL dynamically
    String apiUrl =
        // 'http://122.15.161.229:9494/fladmisssioncommon/common/flpbdwhocoadvanceip%20$refNo,$patientId';
        '${HTTPService.emrBaseURL}/flcommon/common/flhopapatientbilldetails%20$patientId,$type';

  
    debugLog('Due patient search  Controller url is  === : $apiUrl');

    try {
      // Send the GET request
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        // If the server returns a 200 OK response, parse the data
        final responseData = json.decode(response.body);
        return PatientDetailsResponse.fromJson(responseData['data']);
      } else {
        // If the server returns an error, throw an exception
        throw Exception('Failed to load data');
      }
    }


    catch (e) {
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
      return null;
    }
  }
}
