import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:http/http.dart' as http;

class ReportDropDownController {
  Future<List<Map<String, dynamic>>> fetchDropdownDatas(
    {
      required String dropdownUrl,
    }
  ) async {
      final String apiUrl = dropdownUrl;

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