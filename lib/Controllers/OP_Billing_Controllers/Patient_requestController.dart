import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_request_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;


class InvestigationController {
  static Future<List<InvestigationsModel>> fetchInvestigations() async {
                                                                               //flpbdddwhosuinvestigationcolargument
    final url = Uri.parse('${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdddwhosuinvestigationcolargumentV3%20\'I\'');
   
    final response = await http.get(url);
      debugLog('OP billing patient request controller url is  === $url');
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> investigations = data['data']['data'];
      return investigations
          .map((investigation) => InvestigationsModel.fromJson(investigation))
          .toList();
    } else {
      throw Exception('Failed to load investigations');
    }
  }
}

