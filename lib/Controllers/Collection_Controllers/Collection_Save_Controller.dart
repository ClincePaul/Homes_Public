import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/Models/Collection_Models/Collection_Save_Model.dart';
import 'package:http/http.dart' as http;

class CollectionSaveController {
  final String apiUrl =
      "${HTTPService.emrBaseURL}/patientportal/RnSave"; // Add https:// or http://

  Future<int?> postBillingInfo(CollectionSaveModel billingInfo) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(billingInfo.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
       
  
      debugLog('collection save controller response body == ${response.body}');
        
        final decode = jsonDecode(response.body);
        final responsecode = decode['data']['code'];
        return responsecode;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
