import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OP_BillScreen_Models/Credit_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class PatientCreditController {
  // Future<List<Credit>?> fetchconcession(int pid, BuildContext context) async {
  //   final url =
  //       '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdwhopacredittemplatedetailsforpatient%20$pid,"O","I"';

  //   try {
  //     debugLog('OP billing Credit controller url is  === $url');
  //     final response = await http.get(Uri.parse(url));

  //     if (response.statusCode == 200) {
  //       final Map<String, dynamic> jsonResponse = json.decode(response.body);
       
  //       // Check if the response data is empty
  //       if (jsonResponse['data'] is Map && jsonResponse['data'].isEmpty) {
  //         return null;
  //       }

  //       // Handle the case where `data` might contain an empty list or valid items
  //       final List<dynamic> jsonData = jsonResponse['data']['credit'] ?? [];
  //         
  //       if (jsonData.isNotEmpty) {
  //         return jsonData.map((json) => Credit.fromJson(json)).toList();
  //       } else {
  //         return null;
  //       }
  //     } else {
  //       return null;
  //     }
  //   } catch (e) {
  //     if (e is SocketException) {
  //       // if (context.mounted) {
  //       //   // Navigate to another screen directly
  //       //   Navigator.pushReplacement(
  //       //     context,
  //       //     MaterialPageRoute(
  //       //         builder: (context) =>
  //       //             const ConnectionLost()), // Replace with your desired screen
  //       //   );
  //       // }
  //     }
  //     return null;
  //   }
  // }





  Future<List<Credit>> fetchconcession(int pid) async {
    if (pid <= 0) {
      debugLog('Invalid pid for credit fetch: $pid');
      return [];
    }

    // ✅ Build URI properly
    final uri = Uri.parse(
      '${HTTPService.emrBaseURL}/fladmisssioncommon/common/'
      'flpbdwhopacredittemplatedetailsforpatient $pid,"O","I"',
    );

    debugLog('OP billing Credit controller url === $uri');

    try {
      final response = await http.get(uri);

      debugLog('Credit API status === ${response.statusCode}');


      if (response.statusCode != 200) {
        return [];
      }

      final Map<String, dynamic> jsonResponse =
          json.decode(response.body);

      final data = jsonResponse['data'];
      if (data == null || data['credit'] == null) {
        debugLog('No credit data found');
        return [];
      }

      final List<dynamic> jsonData = data['credit'];


      if (jsonData.isEmpty) return [];

      return jsonData
          .map((e) => Credit.fromJson(e))
          .toList();
    } catch (e, stack) {
      debugLog('❌ Credit fetch exception: $e');
      debugLog(stack.toString());
      return [];
    }
  }


}
