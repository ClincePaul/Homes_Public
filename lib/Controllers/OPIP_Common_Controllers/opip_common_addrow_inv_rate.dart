import 'dart:convert';

import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class AddNewRowInvestigationRate {
  Future<double> fetchingInvRateOnly({
    InpatientCardModel? ipPatient,
    PatientBillingCardModel? opPatient,
    required String whichScreen,
    required int hosuinvestigation,
  }) async {
    String apiUrl = '';
    if (whichScreen == 'OPBILLING') {
      final hopapatient = opPatient?.hoPaPatient ?? 0;
      final creditDueCash = opPatient?.creditDueCash ?? 0;
      apiUrl =                                                 //fllpbdwoutpatientcharge      
          "${HTTPService.emrBaseURL}/fladmisssioncommon/common/fllpbdwoutpatientchargeV2%20$hopapatient,$hosuinvestigation,'$creditDueCash'";
        debugLog('Op add new row new rate controller = $apiUrl');
    } else if (whichScreen == 'IPBILLING') {
      final hopapatient = ipPatient?.hopapatient ?? 0;
      final creditDueCash = ipPatient?.creditduecash ?? 0;
      apiUrl =
          "${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdwinpatientcharge%20$hopapatient,$hosuinvestigation,'$creditDueCash'";
     debugLog('Ip add new row new rate controller = $apiUrl');
    }

    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> decoded = json.decode(response.body);

        final rate = decoded['data']?['investigationrate'];

        if (rate is num) {
          return rate.toDouble();
        } else if (rate is String) {
          return double.parse(rate.trim());
        } else {
          throw Exception('Investigation rate not found');
        }
      } else {
        throw Exception(
          'Failed to fetch rate: ${response.statusCode}',
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
