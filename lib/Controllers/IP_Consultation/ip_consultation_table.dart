import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/IP_Consultation/ip_consultation_table.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class IpConsultationTableController {
  Future<IpConsultModel> fetchIpConsultTableData({
    required int sectiondata,
    required int finanacialyeardata,
    required int hosuconsultant,
    required int hopaPatient,
    required int hosuCredit,
    required int hosuconcession,
    required int ipNo
  }) async {
    final String apiUrl =
        '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdwhoparequisitionentryforfacility%20 $sectiondata,$finanacialyeardata,$hosuconsultant,$hopaPatient,$hosuCredit,$hosuconcession,0,$ipNo'; // put your API URL here
    debugLog('ip consultation table fetching controller is  == $apiUrl');
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body);
        return IpConsultModel.fromJson(responseBody);
      } else {
        throw Exception('Error while fetching IP consultation table');
      }
    } catch (e) {
      rethrow;
    }
  }
}
