import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class CreditOrCashBillController {
  Future<Map<String, dynamic>>? fetchingCreditOrCash(
      int hopapatient,
      double investigationrate,
      String selectedDate,
       ) async {
    // Fixed URL: spaces replaced with %20, commas encoded as %2C
    final apiUrl =
        "${HTTPService.emrBaseURL}/fladmisssioncommon/common/flhopacredittemplatedetailsregistrationcheckV2%20$hopapatient,$investigationrate,'$selectedDate'";
    debugLog('checking cash or credit status after token confirmation url  == $apiUrl');
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        return responseBody['data']['data'][0];
      } else {
        throw Exception('Error fetching data: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
