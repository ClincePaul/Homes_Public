import 'dart:convert';

import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class ConcessionTypeController {
  Future<Map<String, dynamic>> fetchConcessionTypes() async {

    final apiUrl =
        '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdddwhosuconcession';
      debugLog('concesion type controller is  ---  $apiUrl');
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body);
        if (responseBody is Map<String, dynamic>) {
          return responseBody;
        } else {
          return {}; // if response is not a map
        }
      } else {
        return {}; // in case of non-200 response
      }
    } catch (e) {
      return {}; // fail silently
    }
  }
}
