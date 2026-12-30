

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
// import 'package:homes/Global_Widgets/debug_Print.dart';
// import 'package:homes/Services/Http_Service.dart' show HTTPService;
// import 'package:http/http.dart' as http;

// class Doctorupcommingavailability {
//   Future<List<Map<String, dynamic>>> fetchingdoctorsavailability({
//     required BuildContext context,
//     required bool showCircularProgressIndicator,
//     required int hoSuConsultant,
//     required String startDate,
//     required String endDate,
//     required String tokenTypeName,
//     required String oldOrNew,
//     required int hosuHospital,
//     required int hospitalCentreCode,
//   }) async {
//    // print('hospital centre code is  = ${hospitalCentreData}');
//     // SHOW LOADING DIALOG ONLY IF REQUESTED
//     if (showCircularProgressIndicator) {
//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (_) => const Center(child: CustomProgressIndicator()),
//       );
//     }

//     final centreCode = hospitalCentreCode == 0 ? hosuHospital : hospitalCentreCode;

//     List<Map<String, dynamic>> tokenDatesList = [];

//     try {
//       final baseUrl = HTTPService.emrBaseURL;

//       final String apiurl =
//           "$baseUrl/flcommon/common/flhosuconsultanttokendateslistV2 "
//           "$hoSuConsultant,'$startDate','$endDate','$tokenTypeName','$oldOrNew',$centreCode";

  
//       debugLog('🔵 doctor upcoming availability url: $apiurl');

//       final response = await http.get(Uri.parse(apiurl));
  

//       if (response.statusCode != 200) {
//         return [];
//       }

//       // Decode
//       final jsonData = json.decode(response.body);
//       final List<dynamic> yearAndMonth = jsonData['data']['dates'] ?? [];

//       if (yearAndMonth.isEmpty) {
//         return [];
//       }

//       // Extract tokendetails from FIRST month
//       final List<dynamic> details = yearAndMonth[0]['tokendetails'] ?? [];

//       tokenDatesList = details.map<Map<String, dynamic>>((detail) {
//         return {
//           'tokendate': detail['tokendate'],
//           'hosuconsultant': detail['hosuconsultant'],
//           'displaytext': detail['displaytext'],
//           'tokentypes': List<Map<String, dynamic>>.from(
//             detail['tokentypes'].map(
//                 (t) => Map<String, dynamic>.from(t),
//             ),
//           ),
//         };
//       }).toList();

//       return tokenDatesList;
//     } catch (e) {
//       return [];
//     } finally {
//       // Always close dialog
//       if (showCircularProgressIndicator && Navigator.canPop(context)) {
//         Navigator.pop(context);
//       }
//     }
//   }
// }







import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class Doctorupcommingavailability {
  Future<List<Map<String, dynamic>>> fetchingdoctorsavailability({
    required BuildContext context,
    required bool showCircularProgressIndicator,
    required int hoSuConsultant,
    required String startDate,
    required String endDate,
    required String tokenTypeName,
    required String oldOrNew,
    required int hosuHospital,
    required int hospitalCentreCode,
  }) async {
    if (showCircularProgressIndicator) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CustomProgressIndicator()),
      );
    }

    final centreCode = hospitalCentreCode == 0 ? hosuHospital : hospitalCentreCode;

    List<Map<String, dynamic>> tokenDatesList = [];

    try {
      final baseUrl = HTTPService.emrBaseURL;

      final String apiurl =
          "$baseUrl/flcommon/common/flhosuconsultanttokendateslistV3 "
          "$hoSuConsultant,'$startDate','$endDate','$tokenTypeName','$oldOrNew',$centreCode,2";


  
      debugLog('🔵 doctor upcoming availability url: $apiurl');

      final response = await http.get(Uri.parse(apiurl));
  

      if (response.statusCode != 200) {
        return [];
      }

      // Decode
      final jsonData = json.decode(response.body);
      final List<dynamic> yearAndMonth = jsonData['data']['dates'] ?? [];

      if (yearAndMonth.isEmpty) {
        return [];
      }

      // Extract tokendetails from FIRST month
      final List<dynamic> details = yearAndMonth[0]['tokendetails'] ?? [];

      tokenDatesList = details.map<Map<String, dynamic>>((detail) {
        return {
          'tokendate': detail['tokendate'],
          'hosuconsultant': detail['hosuconsultant'],
          'displaytext': detail['displaytext'],
          'tokentypes': List<Map<String, dynamic>>.from(
            detail['tokentypes'].map(
                (t) => Map<String, dynamic>.from(t),
            ),
          ),
        };
      }).toList();

      return tokenDatesList;
    } catch (e) {
      return [];
    } finally {
      // Always close dialog
      if (showCircularProgressIndicator && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
