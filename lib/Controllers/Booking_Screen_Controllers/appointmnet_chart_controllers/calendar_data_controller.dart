import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/appointment_chart_model.dart/calendar_data_model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class CalendarDataController {
  Future<ChartCalendarData?> fetchChartCalendarData(
      BuildContext context,
      int hosuconsultant,
      int year,
      int month,
      int hosuhospital,
      int hospitalCentreCode,
      ) async {
     final passingHospitalCentreCode =hospitalCentreCode == 0 ? hosuhospital : hospitalCentreCode;
    final url =
        "${HTTPService.emrBaseURL}/flcommon/common/flhopapatientbookingchart%20$hosuconsultant,$year,$month,$passingHospitalCentreCode";

    try {
      debugLog('chart data calendar url is  == $url');

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) =>
            const Center(child: CustomProgressIndicator()),
      );

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return ChartCalendarData.fromJson(jsonData);
      } else {
        throw Exception("Failed to load data: ${response.statusCode}");
      }
    } catch (e) {
       debugLog("Calendar API error: $e");
      rethrow;
    } finally {
      if (context.mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}