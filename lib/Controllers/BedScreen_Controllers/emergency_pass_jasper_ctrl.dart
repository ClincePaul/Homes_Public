import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class OPIPCommonJasperController {
  // Method to fetch the Jasper report and return the PDF data as a memory stream
  Future<Uint8List?> commonJasperReport(
      int responseCode, BuildContext context, int copyororginal) async {
    String baseUrl =
        '${HTTPService.emrBaseURL}/jrcommon/jrcommonbreport/jremergencypassreceipt($responseCode,%27E%27,$copyororginal)/0/emergencypassreceipt';
   debugLog('opip common jasper generator = $baseUrl');
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        if (response.bodyBytes.isNotEmpty) {
          return response.bodyBytes; // Return the PDF as byte data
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
                    const ConnectionLost()), // Replace with your desired screen
          );
        }
      }
      return null;
    }
  }
}
