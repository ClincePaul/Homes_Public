// lib/services/api_service.dart

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/IP_Billing_Models/Intimation_First_fetchData_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class ApiService {
  

  final String url = '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flhopapatientprovisonal';

  

  Future<PatientModel> fetchintimationPatientData(int hopapatient ,BuildContext context) async {
    debugLog('Intimation_first_fetchingdata_controller url is  ====  $url $hopapatient"');
    try {
      final response = await http.get(Uri.parse("$url $hopapatient"));
      

      if (response.statusCode == 200) {
        // If the server returns a successful response (200 OK), parse the JSON
        return PatientModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load patient data');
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
      throw Exception('Failed to load patient data: $e');
    }
  }
}





