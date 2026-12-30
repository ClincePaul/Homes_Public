import 'dart:convert'; // Import for encoding and decoding JSON data
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http; // Import for making HTTP requests

/// A controller class for managing and fetching inpatient information from an API.
class InPatientSearchController {
  var ippatientsearchlink = HTTPService.emrBaseURL;

  /// [pid] The patient ID to use for fetching the inpatient data.

  Future<List<InpatientCardModel>> fetchInPatientInfo(
      int pid, BuildContext context) async {
  

    final url =
        '$ippatientsearchlink/fladmisssioncommon/common//flpbdwlabhoenrequisitioninvestigationbilling%20$pid';


    debugLog('IP billing patient billing search url is  == : $url');

    try {
      // Make a GET request to the API endpoint
      final response = await http.get(Uri.parse(url));

          
      // Check if the response status code is 200 (OK)
      if (response.statusCode == 200) {
        // Decode the response body as JSON
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        
        // Check if the JSON response indicates success
        if (jsonResponse['success'] == true) {
          // Check if there is an error message in the data
          if (jsonResponse['data'] != null &&
              jsonResponse['data']['error'] != null) {
               
            if (context.mounted) {
              CoreConsts().showCustomSnackBar(
                leading: FontAwesomeIcons.bedPulse,
                context: context,
                showCloseIcon: true,
                borderColor: ColorConstants.brightOrange2,
                message: "Patient Not Found !!",
                subMessage: "Try searching for a new ID or register.",
                color: Colors.deepOrange,
                duration: 3,
              );
            }

            return []; // Return an empty list if there is an error in the response data
          }

          // Extract the list of inpatient data from the response
          final List<dynamic> jsonData =
              jsonResponse['data']['inpatient'] ?? [];
       
          // Check if the JSON data list is not empty
          if (jsonData.isNotEmpty) {
            return jsonData
                .map((json) => InpatientCardModel.fromJson(json))
                .toList();
          } else {
            return []; // Return an empty list if no inpatient data is found
          }
        } else {
      
          return []; // Return an empty list if the API indicates failure
        }
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.bedPulse,
            context: context,
            showCloseIcon: false,
            borderColor: ColorConstants.brightOrange2,
            message: "Patient Not Found ",
            subMessage: "Try searching for a new ID or register.",
            color: Colors.deepOrange,
            duration: 3,
          );
        }

        return []; // Return an empty list if the request fails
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
      } else {}
      return []; // Return an empty list if an exception occurs
    }
  }
}
