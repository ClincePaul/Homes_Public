import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class OPIPCommonJasperController {
  // Method to fetch the Jasper report and return the PDF data as a memory stream
  Future<Uint8List?> opipCommonJasperReport(int responseCode,
      BuildContext context, String tabname, int copyororginal) async {
    // Adding the correct scheme (http://) to the URL
    final String tabNameParam = _getTabNameParam(tabname);
    debugLog('tabname is  == $tabNameParam');

    String baseUrl = '${HTTPService.jasperbaseurl}/jrcommon/jrcommonbreport/jrcommonreceiptprint';

    // '${HTTPService.jasperbaseurl}/jrcommon/jrcommonbreport/jrcommonreceiptprint';
    // final reportParams = '(866134,\'O\',1)';  // Ensure 'O' is properly handled
    final reportParams = '($responseCode,\'$tabNameParam\',$copyororginal)';
    String fullUrl = '';

    if (tabNameParam == 'F') {
      fullUrl = '$baseUrl$reportParams/0/AdvanceReciept';
    } else if (tabNameParam == 'A') {
      fullUrl = '$baseUrl$reportParams/0/AdvanceReciept';
    } else {
      fullUrl = '$baseUrl$reportParams/0/BillReceiptHomes';
    }
    debugLog('OPIP common jasper controller url is  === : $fullUrl');

    try {
      final response = await http.get(Uri.parse(fullUrl));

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

  String _getTabNameParam(String tabName) {
    const tabMap = {
      'Appointment': 'B',
      'Registration': 'R',
      'Outpatient': 'O',
      'Due': 'D',
      'Advance': 'A',
      'Refund': 'F',
      'Requisition': 'I',
      'Pharmacy': 'P',
      'Receipt': 'C',
      'Payment': 'M',
      'Consolidation': "L",
      'IP Consultation':'I'
      
    };
    return tabMap[tabName] ?? 'O'; // Return 0 if tab name is not found
  }
}
