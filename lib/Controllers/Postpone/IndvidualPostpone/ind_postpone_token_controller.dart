import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:homes/Models/Postpone/Postponding_Tokens_Model.dart';

class IndPostpondingTokensController {
  static Future<List<PostpondingToken>> fetchIndPostpondingTokens(
    BuildContext context,
    int hosuconsultant,
    String selectedDate,
    String selectedDateForFetchingTokens,
    String tokenType,
    int endCode,
    int hopaPatient,
    int hosuHospital
  ) async {
    // ✅ Show loading indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>const Center(child: CustomProgressIndicator()),
    );

    try {
      String startDate = DateFormat('yyyy-MM-dd')
          .format(DateTime.parse(selectedDateForFetchingTokens));
      String endDate =
          DateFormat('yyyy-MM-dd').format(DateTime.parse(selectedDate));

        

      // ✅ Construct API URL dynamically
      final apiUrl =
          '${HTTPService.emrBaseURL}/flcommon/common/flhopaptientbookingpostponedetailsV2%20'
          '$hosuconsultant,%22$startDate%22,%22$endDate%22,$tokenType,$endCode,$hopaPatient,$hosuHospital';

      debugLog('Postponed tokens API URL → $apiUrl');

      // ✅ Call API
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
          
        final FetchedTokenResponse data = FetchedTokenResponse.fromJson(jsonData);

        // ✅ Combine all tokens into one list
        List<PostpondingToken> allTokens = [];
        if (data.tokenArr.isNotEmpty) {
          allTokens.addAll(data.tokenArr);
        }

        return allTokens;
      } else {
        debugLog('Error: Server returned ${response.statusCode}');
        return [];
      }
    } catch (e) {
      debugLog('Error fetching postponed tokens: $e');
      return [];
    } finally {
      // ✅ Always dismiss loading dialog
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
