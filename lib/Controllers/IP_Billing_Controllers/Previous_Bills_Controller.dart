import 'dart:convert';  // Import for encoding and decoding JSON data
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OP_BillScreen_Models/Bill_Preview_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;  // Import for making HTTP requests

/// A controller class for managing and fetching bill preview data from an API.
class BillPreviewController {
  
  /// Fetches bill preview data from the API based on the provided parameters.
  ///
  /// [code] The code used to query specific bill data.
  /// [status] The status filter for the bill data.
  /// [tabname] The name of the tab for which data is being requested.
  /// 
  /// Returns a [ResponseModel] containing the bill preview data if the request is successful,
  /// or throws an [Exception] if the request fails or an error occurs.
  Future<ResponseModel> fetchData(int code, int status, String tabname ,BuildContext context) async {
    try {
      // Determine the tab name parameter based on the provided tab name
      final int tabNameParam;
      if (tabname == "") {
        tabNameParam = 7;  // Default tab name parameter if tabname is empty
      } else {
        tabNameParam = _getTabNameParam(tabname);  // Convert tab name to corresponding parameter
      }
      
      // Construct the API URL with query parameters
      final String apiUrl =
          '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flcommonbillprint%20$code,$status,$tabNameParam';
      
      debugLog('IP billing bill preview controller is  == $apiUrl');

      
      // Make a GET request to the API endpoint
      final response = await http.get(Uri.parse(apiUrl));

      // Check if the request was successful
      if (response.statusCode == 200) {
        // Decode the response body as JSON
        final Map<String, dynamic> jsonResponse = json.decode(response.body);

        // Convert the JSON response to a ResponseModel object
        return ResponseModel.fromJson(jsonResponse);
      } else {
        // Throw an exception if the request failed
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
                   const ConnectionLost()), // Replace with your desired screen
          );
        }
      } else {
        
      }
      throw Exception('Error occurred while fetching data');
    }
  }

  /// Converts a tab name to its corresponding parameter value.
  ///
  /// [tabName] The name of the tab.
  /// 
  /// Returns an [int] representing the tab name parameter. Returns 0 if the tab name is not found.
  int _getTabNameParam(String tabName) {
    // Map of tab names to their corresponding parameter values
    const tabMap = {
      'Appointment': 1,
      'Registration': 2,
      'Outpatient': 3,
      'Due': 4,
      'Advance': 5,
      'Refund': 6,
      'Requisition': 7,
      'Pharmacy': 8,
      'Receipt': 9,
      'Payment': 10,
      'Consolidation': 11,
    };

    // Return the parameter value for the provided tab name, or 0 if not found
    return tabMap[tabName] ?? 0;
  }
}
