import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/c_form/c_form_details_model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class CFormFetchDetails {
  Future<CFormDetailsModel?> fetchData({
    required BuildContext context,
    required int hopapatient,
  }) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CustomProgressIndicator(),
      ),
    );

    try {
      final baseUrl = HTTPService.emrBaseURL;

      final String apiUrl =
          "$baseUrl/flcommon/common/flhopapatientcformedit $hopapatient";

      debugLog('C-Form fetch Details URL: $apiUrl');

      final response = await http.get(
        Uri.parse(apiUrl),
      );

      debugLog(
        'C-Form fetch response status: ${response.statusCode}',
      );

      debugLog(
        'C-Form fetch response body: ${response.body}',
      );

      if (response.statusCode != 200) {
        return null;
      }

      final Map<String, dynamic> jsonData = json.decode(response.body);

      final List<dynamic> dataList = jsonData['data']?['data'] ?? [];

      if (dataList.isEmpty) {
        return null;
      }

      final Map<String, dynamic> firstData =
          Map<String, dynamic>.from(dataList.first);

      final CFormDetailsModel cFormDetails =
          CFormDetailsModel.fromJson(firstData);

      return cFormDetails;
    } catch (e) {
      debugLog('C-Form fetch error: $e');
      return null;
    } finally {
      if (context.mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
