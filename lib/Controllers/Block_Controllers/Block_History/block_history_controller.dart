import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Block_Models/block_history_model.dart';
import 'package:http/http.dart' as http;
import 'package:homes/Global_Widgets/notifications/core_consts.dart';

import '../../../Services/Http_Service.dart' show HTTPService;

class BlockHistoryController {
  Future<BlockHistoryModel?> fetchBlockHistory(
      BuildContext context,
      int hopapatient,
  ) async {

    final String apiUrl =
        '${HTTPService.emrBaseURL}/flcommon/common/flhopapatientblockinghistory $hopapatient';
     debugLog('block history url is  = $apiUrl');
    try {
      final response = await http.get(Uri.parse(apiUrl));

      // ✅ SUCCESS
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        return BlockHistoryModel.fromJson(responseBody);
      }

      // ❌ API ERROR (400, 404, 500, etc.)
      else {
        CoreConsts().showCustomSnackBar(
          context: context,
          message: "Server Error (${response.statusCode})",
          color: Colors.deepOrange,
        );

        debugPrint('API Error: ${response.body}');
        return null;
      }
    }

    // ❌ NETWORK / PARSING ERROR
    catch (e) {
      CoreConsts().showCustomSnackBar(
        context: context,
        message: "Network error. Please try again.",
        color: Colors.red,
      );

      debugPrint('Exception: $e');
      return null;
    }
  }
}

