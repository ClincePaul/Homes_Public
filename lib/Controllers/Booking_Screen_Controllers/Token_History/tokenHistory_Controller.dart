
import 'dart:convert';
import 'dart:core' as http;
import 'dart:core';

import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/Token_History/token_history_model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class TokenhistoryController {
  Future<TokenHistoryModel?> fetchHistoryTokens(
      BuildContext context,
      int hosuconsultant,
      String startDate,
      String endDate) async {
    
    final url =
        "${HTTPService.emrBaseURL}/flcommon/common/flhosuconsultantavailabletoken%20$hosuconsultant,'$startDate','$endDate'";

      debugLog('tokn history url is == $url');
    try {
      // Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CustomProgressIndicator()),
      );

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body);
        return TokenHistoryModel.fromJson(responseBody);
      }

    } catch (e) {
      //

    } finally {
      // Always close dialog
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }

    return null;
  }
}
