import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Postpone/postponecalendardata.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class PostponeCalendar {
  Future<Postponecalendardata?> fetchCalendarData(
      BuildContext context, int hosuconsultant, int year, int month) async {
    final url =
        "${HTTPService.emrBaseURL}/flcommon/common/flhococonsultationtokendate%20$hosuconsultant,$year,$month";

    try {
      debugLog('global postpone calendar url is  == $url');

      // Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CustomProgressIndicator()),
      );

      final response = await http.get(Uri.parse(url));
    
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return Postponecalendardata.fromJson(jsonData);
      } else {
        throw Exception("Failed to load data: ${response.statusCode}");
      }
    } catch (e) {
      rethrow;
    } finally {
      // Ensure the dialog is dismissed
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
