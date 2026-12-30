import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class CardPrinterController {
  Future<Map<String, dynamic>?> fetchcardElements(
      BuildContext context, int hopapatient, String printerName) async {
    String baseUrl = HTTPService.emrBaseURL;

    final String url = "$baseUrl/fladmisssioncommon/common/"
        "fldsregistrationcardlabelprinternew%20$hopapatient,%27$printerName%27";
        
    debugLog("Calling card printer URL: $url");
    try {
      final response = await http.get(Uri.parse(url));

      debugLog("card printer Response: ${response.body}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true && jsonResponse['data'] != null) {
          // ✅ Return FULL backend data exactly as received
          return jsonResponse['data'] as Map<String, dynamic>;
        } else {
          debugLog("⚠️ success=false or data is null");
        }
      } else {
        debugLog("⚠️ HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      debugLog("🔥 Exception while fetching label: $e");
    }

    return null;
  }
}
