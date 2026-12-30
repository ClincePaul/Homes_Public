import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_report_table.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class PatientInvestigationController {
  Future<PatientInvestigationResponse?> fetchPatientInvestigation(
      int hopapatient,
      String tabViewCode,
      String firstFilter,
      int secondFilter,
      BuildContext context
      ) async {
        showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CustomProgressIndicator()),
    );
    try {
      final url =
          '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpatientinvestigationlist $hopapatient,\'$tabViewCode\',\'$firstFilter\', $secondFilter';
       debugLog('OPIP Report table Url = $url');
      final response = await http.get(Uri.parse(url));
     
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return PatientInvestigationResponse.fromJson(jsonData);
      } else {
        debugLog('Error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      debugLog('Exception: $e');
      return null;
    }finally {
      // Close the progress indicator
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
