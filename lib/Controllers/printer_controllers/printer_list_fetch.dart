import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class MobilePrintersList {
  Future<List<Map<String, dynamic>>> fetchPrinterList(
    int suuser,
    int printerCode,
  ) async {
    final String apiUrl =
        '${HTTPService.emrBaseURL}/flcommon/common/hosuavailableprinter%20$suuser,$printerCode';

        debugLog('printer list url is  == $apiUrl');
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> decoded = json.decode(response.body);

        if (decoded['success'] == true &&
            decoded['data'] != null &&
            decoded['data']['data'] != null) {
          
          final List<dynamic> printerList = decoded['data']['data'];

          return List<Map<String, dynamic>>.from(printerList);
        } else {
          debugLog('Invalid response format: ${response.body}');
          return [];
        }
      } else {
         debugLog('Failed to load printers. Status code: ${response.statusCode}');
        return [];
      }
    } catch (e) {
       debugLog('Error fetching printer list: $e');
      return [];
    }
  }
}
