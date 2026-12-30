import 'dart:convert';

import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class ReportMainDropdownController {
  final String apiUrl =
      '${HTTPService.emrBaseURL}/flcommon/common/rnhosureportdropdown%20${HTTPService.moduleNo}';

  Future<List<Map<String, dynamic>>> fetchMainDropdownData() async {
    debugLog('full report main dropdown = $apiUrl');
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);

        // 🔥 Access nested data -> data
        final List<dynamic> dataList =
            decodedData['data']['data'] ?? [];

        return dataList
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
      } else {
        throw Exception(
          'Failed to load data. Status Code: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching dropdown data: $e');
    }
  }
}