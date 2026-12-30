import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class BlockingCategoryController {
  final String url = "${HTTPService.emrBaseURL}/flcommon/common/flladropdown%2058";

  Future<List<Map<String, dynamic>>> fetchBlockingCatgItems() async {
    debugLog('blocking category controller url is  == $url');
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        if (jsonData['success'] == true) {
          List<dynamic> items = jsonData['data']['data'];
          // Convert each item to Map<String, dynamic>
          return items.map((e) => e as Map<String, dynamic>).toList();
        } else {
          throw Exception(jsonData['message'] ?? "Unknown error");
        }
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Failed to fetch data: $e");
    }
  }
}
