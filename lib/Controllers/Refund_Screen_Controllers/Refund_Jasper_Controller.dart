import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class JasperRefundReportController {
  // Method to fetch the Jasper report and return the PDF data as a memory stream
  Future<Uint8List?> fetchRefundPdfReport(
      int responseCode, BuildContext context) async {
    final url =
        '${HTTPService.jasperbaseurl}/jrcommon/jrcommonbreport/jrcommonreceiptprint($responseCode,\'F\',1)/0/AdvanceReciept';

    debugLog('REFUND JASPER CONTROLLER URL AFTER SAVE IS  === $url');

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        // Return the PDF as byte data
        return response.bodyBytes;
      } else {
        // Handle error if the status code is not 200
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
