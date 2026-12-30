
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

import '../../Models/OP_BillScreen_Models/Requested_Investigation_Model.dart';


class RequestedInvestigationsListController {
  // Fetch requested investigations based on the patient's billing card
  Future<List<RequestedInvestigations>?> fetchRequestedInvestigations(PatientBillingCardModel patient ,BuildContext context) async {
    // Check if we're running on the Web platform                             //flpbdddwhopacorequisition
    final String apiUrl = '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdddwhopacorequisitionV2%20${patient.hoPaPatient}';
    final url = Uri.parse(apiUrl);   

    debugLog('OP billing requested investigation url is  === $url');
    try {
     
      final response = await http.get(url);

      // If the response status is successful (200)
      if (response.statusCode == 200) {
   
        final Map<String, dynamic> responseData = json.decode(response.body);

        // Check if the expected structure exists in the response
        if (responseData.containsKey('data') &&
            responseData['data'] is Map<String, dynamic> &&
            responseData['data'].containsKey('data')) {
          final List<dynamic> dataList = responseData['data']['data'] as List<dynamic>;

          // Map the list to RequestedInvestigations model objects
          return dataList
              .map((item) => RequestedInvestigations.fromJson(item as Map<String, dynamic>))
              .toList();
        } else {
           
          return null;
        }
      } else {
        return null;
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
      return null;
    }
  }
}
