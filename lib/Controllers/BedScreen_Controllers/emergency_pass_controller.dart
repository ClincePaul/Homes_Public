import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class EntryPassController {
  /// Fetch entry pass data and handle errors by showing SnackBar
  Future<Map<String, dynamic>?> fetchPassData(BuildContext context) async {
    String apiUrl =
        '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flhocobookingemergencypass';
    debugLog('emergency pass table data is  ==  $apiUrl');
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body);
       
         
  
        if (responseBody == null || responseBody.isEmpty) {
          if (context.mounted) {
            CoreConsts().showCustomSnackBar(
              context: context,
              showCloseIcon: true,
              borderColor: Colors.redAccent,
              message: "Failed To Fetch Data",
              subMessage: "No emergency pass data found.",
              color: Colors.red.shade400,
              duration: 3,
            );
          }

          return null;
        }

        return responseBody;
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            showCloseIcon: true,
            borderColor: Colors.redAccent,
            message: "Failed To Fetch Data",
            subMessage: "Error fetching emergency pass data.",
            color: Colors.red.shade400,
            duration: 3,
          );
        }

        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
