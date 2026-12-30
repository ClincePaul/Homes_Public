// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:homes/Global_Widgets/debug_Print.dart';
// import 'package:homes/Services/Http_Service.dart' show HTTPService;
// import 'package:http/http.dart' as http;

// class TokenHistoryMonthAndYearController {
//   Future<List<Map<String, dynamic>>> fetchTokenHistory(
//       BuildContext context, int hosuconsultant) async {
    
//     final String baseUrl =
         // "${HTTPService.emrBaseURL}/flcommon/common/flcalendertokenlists%20$hosuconsultant";

  
//     debugLog('Token Month List URL == $baseUrl');

//     try {
//       final encodedUrl = Uri.parse(baseUrl);
//       final response = await http.get(encodedUrl);

//       if (response.statusCode == 200) {
//         final decoded = json.decode(response.body);

//         final dates = decoded["data"]?["dates"];

//         if (dates is List) {
//           return dates.map((e) => Map<String, dynamic>.from(e)).toList();
//         } else {
//           throw Exception("dates is not a List");
//         }
//       } else {
//         throw Exception(
//           "Failed to fetch data: ${response.statusCode} - ${response.body}",
//         );
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }
// }



import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class TokenHistoryMonthAndYearController {
  Future<List<Map<String, dynamic>>> fetchTokenHistory(
      {
        required BuildContext context,
        required int hosuconsultant,
        required int hosuHospital,
        required int hospitalCentreCode,

      }) async {
     final centreCode = hospitalCentreCode == 0 ? hosuHospital : hospitalCentreCode;
    final String baseUrl = "${HTTPService.emrBaseURL}/flcommon/common/flhosuconsultanttokendateslistV3%20$hosuconsultant,'','','','',$centreCode,1";
  
    debugLog('Token Month List URL == $baseUrl');

    try {
      final encodedUrl = Uri.parse(baseUrl);
      final response = await http.get(encodedUrl);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        final dates = decoded["data"]?["dates"];

        if (dates is List) {
          return dates.map((e) => Map<String, dynamic>.from(e)).toList();
        } else {
          throw Exception("dates is not a List");
        }
      } else {
        throw Exception(
          "Failed to fetch data: ${response.statusCode} - ${response.body}",
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
