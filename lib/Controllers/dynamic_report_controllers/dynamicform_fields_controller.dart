import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/dynamic_report_models/dynamicform_fields_model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class DynamicFormFieldsCtrl {
  HospitalReportResponse? responseModel;

  Future<void> fetchHospitalReport({
    required BuildContext context,
    required int reportTypeDataValue,
  }) async {
    String apiUrl = "${HTTPService.emrBaseURL}/flcommon/common/rnhosureport%20$reportTypeDataValue";
     debugLog('apu url of fetchDynamicReport form fields = $apiUrl');
    try {
      final http.Response response = await http.get(
        Uri.parse(apiUrl),
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        responseModel = HospitalReportResponse.fromJson(jsonData);
      } else {
        debugLog("Server Error: ${response.statusCode}");
      }
    } on SocketException {
      debugLog('network error');
    } catch (e) {
      debugLog('error is $e');
    } 
  }
}
