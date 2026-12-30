import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/Models/Due_Models/Due_Save_Model.dart';
import 'package:http/http.dart' as http;

class DueBillingInfoController {
  final String apiUrl =
      "${HTTPService.emrBaseURL}/patientportal/RnSave"; // Add https:// or http://

  Future<int?> postBillingInfo(DueBillingInfo billingInfo) async {
     debugLog('due save controller = $apiUrl');
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(billingInfo.toJson()),
      );
 
      if (response.statusCode == 200 || response.statusCode == 201) {
          
              final decoded = jsonDecode(response.body);
      final int responseCode = decoded['data']['code'];
        return responseCode;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
