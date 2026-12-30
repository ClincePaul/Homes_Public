import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Postpone/Postpone_Table_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class IndPostponeTableController{
  static Future<List<TokensArrayModel>> fetchIndPostponeTable(
      BuildContext context,
      int hosuconsultant,
      String selecteDdate,
      String tokenType,
      String selectedDateForFetchingTokens,
      int hopapatient,
      int hosuHospital
      ) async {
       
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CustomProgressIndicator()),
    );
    try {
      String startDate = '';
      String nextDateString = '';

      if (selectedDateForFetchingTokens.isEmpty) {
          
        DateTime parsedDate = DateTime.parse(selecteDdate);
        DateTime dayAfterSelectedDate = parsedDate.add(const Duration(days: 1));

        startDate =
            DateFormat('yyyy-MM-dd').format(DateTime.parse(selecteDdate));
        nextDateString = DateFormat('yyyy-MM-dd').format(dayAfterSelectedDate);
      
      } else {
      
        // here selected date should be the lastdate ok
        DateTime parsedDate = DateTime.parse(selecteDdate);
        DateTime dayAfterSelectedDate =
            DateTime.parse(selectedDateForFetchingTokens);

        startDate = DateFormat('yyyy-MM-dd').format(dayAfterSelectedDate);
        nextDateString = DateFormat('yyyy-MM-dd').format(parsedDate);
      }


      String apiUrl =
          '${HTTPService.emrBaseURL}/flcommon/common/flhopaptientbookingpostponedetailsV2%20$hosuconsultant,%22$startDate%22,%22$nextDateString%22,$tokenType,0,$hopapatient,$hosuHospital';

      debugLog('ind postpone table api url is = $apiUrl'); //

      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final PostponeResponse data = PostponeResponse.fromJson(jsonData);
        return data.tokensArray;
      } else {
        return []; // return empty list on error
      }
    } catch (e) {
      return []; // return empty list on exception
    } finally {
      // Always dismiss loading dialog
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
