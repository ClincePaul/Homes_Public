import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/BedScreen_Models/BedScreen_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_screen.dart';
import 'package:http/http.dart' as http;

class BedDataController {
  var bedstatuslink = HTTPService.emrBaseURL;

  Future<BedData?> fetchBedData(String? bedStatus, BuildContext context) async {
    try {
      String apiUrl =
          '$bedstatuslink/fladmisssioncommon/common/fladmissionbedstatus%202,$bedStatus';
      debugLog('Bed Screen url link is  == $apiUrl');
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        Map<String, dynamic> json = jsonDecode(response.body);
        
        return BedData.fromJson(json);
      } else {
        // Handle HTTP errors
        throw Exception(
            'Failed to load bed data. Status code: ${response.statusCode}');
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

  void dispose() {
    // Clean up resources if needed
  }
}
