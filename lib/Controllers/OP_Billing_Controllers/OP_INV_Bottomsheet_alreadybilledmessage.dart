import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class InvestigationAlreadyBilled {
 
  Future<String?> checkInvestigationAlreadyBilled(int hopapatient, int hosuinvestigation) async {

     final String apiUrl = '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flhosuinvestigartioncheck%20$hopapatient,$hosuinvestigation'; // define your URL here
    debugLog('invstigation alrady billd  == $apiUrl');
    try {

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        
        final decoded = json.decode(response.body) as Map<String, dynamic>;
     
      int datavalue = decoded['data']['data'][0]['datavalue'];
      String alradybilldmssag = '';

      if(datavalue == 1){
        alradybilldmssag = decoded['data']['data'][0]['displayvalue'];
      }
        return alradybilldmssag;
      } else {
        // Handle non-200 response gracefully
        return null;
      }
    } catch (e) {
      // You can log the error here if needed
      return null;
    }
  }
}
