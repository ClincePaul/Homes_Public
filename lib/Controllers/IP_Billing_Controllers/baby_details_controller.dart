import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/IP_Billing_Models/baby_details_model.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:http/http.dart' as http;

class BabyDetailsController {
  Future<BabyDetailsModel> fetchBabyDetails({
    required BuildContext context,
    required String babyID,
  }) async {
    String apiUrl =
        '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flhoenrequisitionpatientbabydetail%20$babyID';

    debugLog('baby details controller is  = $apiUrl');
    // Show loader
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CustomProgressIndicator()),
    );

    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body);
        return BabyDetailsModel.fromJson(responseBody);
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching baby details: $e');
    } finally {
      // ✅ Safely close dialog
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
