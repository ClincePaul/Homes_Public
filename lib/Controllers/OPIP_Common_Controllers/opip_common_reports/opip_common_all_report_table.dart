import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OPIP_Common_Models/opip_common_reports/opip_common_all_report_model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class OpipCommonAllReportTable {
  Future<OpIpAllReportsModel?> fetchOpIpAllReports(
    int hopapatient,
    String tabViewCode,
    BuildContext context,
  ) async {
    // Show progress indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CustomProgressIndicator()),
    );

    try {
      final url =
          '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpatientinvestigationlist%20$hopapatient,$tabViewCode';
      debugLog('OPIP Report table Url = $url');

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return OpIpAllReportsModel.fromJson(jsonData);
      } else {
        debugLog('Error: ${response.statusCode} - ${response.reasonPhrase}');
        return null;
      }
    } catch (e) {
      debugLog('Exception while fetching OPIP reports: $e');
      return null;
    } finally {
      // Close the progress indicator
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}