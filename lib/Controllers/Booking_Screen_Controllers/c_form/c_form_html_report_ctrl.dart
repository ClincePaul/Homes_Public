import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:http/http.dart' as http;

class CFormHtmlController {
  Future<String?> fetchCFormHtml({
    required BuildContext context,
    required int patientId,
  }) async {
    final String url =
        '${HTTPService.emrBaseURL}/flcommon/common/flhopapatientcform%20$patientId';

    try {
      debugLog('C Form HTML URL == $url');

      final response = await http.get(
        Uri.parse(url),
      );

      debugLog(
        'C Form HTML response status == ${response.statusCode}',
      );

      if (response.statusCode != 200) {
        debugLog(
          'Failed to fetch C Form HTML == ${response.body}',
        );
        return null;
      }

      final Map<String, dynamic> responseData =
          jsonDecode(response.body);

      // Check API success
      final bool success = responseData['success'] == true;

      if (!success) {
        debugLog(
          'C Form HTML API failed == ${responseData['message']}',
        );
        return null;
      }

      // Get data object
      final Map<String, dynamic>? data =
          responseData['data'] as Map<String, dynamic>?;

      if (data == null) {
        debugLog('C Form HTML: data is null');
        return null;
      }

      // HTML is directly a String
      final String? html = data['html']?.toString();

      if (html == null || html.trim().isEmpty) {
        debugLog('C Form HTML: html is empty');
        return null;
      }

      debugLog(
        'C Form HTML fetched successfully. Length == ${html.length}',
      );

      return html;
    } on SocketException catch (e) {
      debugLog('C Form HTML network error == $e');
      return null;
    } on FormatException catch (e) {
      debugLog('C Form HTML JSON parsing error == $e');
      return null;
    } catch (e) {
      debugLog('C Form HTML error == $e');
      return null;
    }
  }
}
