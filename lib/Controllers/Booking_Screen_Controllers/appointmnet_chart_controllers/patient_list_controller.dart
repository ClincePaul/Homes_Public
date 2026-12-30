import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/appointment_chart_model.dart/chart_patient_list_model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class ChartPatientListController {
  Future<ChartPatientsData?> fetchChartpatientslist(BuildContext context,
      int hosuconsultant, String selectedDate, int hosuhospital , int hospitalCentreCode) async {
        final passingHospitalCentreCode = hospitalCentreCode == 0 ? hosuhospital : hospitalCentreCode; 
    final url =
        "${HTTPService.emrBaseURL}/flcommon/common/flhopapatientbookingpchartpatientdetail%20$hosuconsultant,'$selectedDate',$passingHospitalCentreCode,2";

    try {
      debugLog('chart patient data  url is  == $url');

  
      final response = await http.get(Uri.parse(url));
   
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
         
        return ChartPatientsData.fromJson(jsonData);
      } else {
        throw Exception("Failed to load data: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    }
  }
}
