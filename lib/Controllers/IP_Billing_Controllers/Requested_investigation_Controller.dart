import 'dart:convert'; // Import for encoding and decoding JSON data
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/IP_Billing_Models/Requested_Inveestigation.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http; // Import for making HTTP requests

/// A controller class for managing and fetching requested investigations for a patient.
class RequestedInvestigationsListController {
  /// [patient] An instance of [InpatientCardModel] containing patient details.

  Future<List<IpRequestedInvestigations>?> fetchRequestedInvestigations(
      InpatientCardModel patient, BuildContext context) async {
    final String apiUrl =
        '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdddwhopacorequisitioninpatient%20${patient.patientcode}';
    final url = Uri.parse(apiUrl); // Convert the URL string to a Uri object

    debugLog('Requested investigation controller is  === $url');

    try {
      // Make a GET request to the API endpoint
      final response = await http.get(url);

      // Check if the response status code is 200 (OK)
      if (response.statusCode == 200) {
        // Decode the response body as JSON
        final Map<String, dynamic> responseData = json.decode(response.body);

        // Check if the JSON response contains the expected structure
        if (responseData.containsKey('data')) {
          // Check if 'data' is an empty object
          if (responseData['data'] is Map<String, dynamic> &&
              responseData['data'].isEmpty) {
            return []; // Return an empty list to indicate no investigations found
          }

          if (responseData['data'] is Map<String, dynamic> &&
              responseData['data'].containsKey('detail') &&
              responseData['data']['detail'] is List) {
            // Extract the list of requested investigations from the response data
            final List<dynamic> dataList =
                responseData['data']['detail'] as List<dynamic>;

            return dataList
                .map((item) => IpRequestedInvestigations.fromJson(
                    item as Map<String, dynamic>))
                .toList();
          } else {
            return null; // Return null to indicate failure
          }
        } else {
          return null; // Return null to indicate failure
        }
      } else {
        return null; // Return null to indicate failure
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
      return null;
    }
  }
}
