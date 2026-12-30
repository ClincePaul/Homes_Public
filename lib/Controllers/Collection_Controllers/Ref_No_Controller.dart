import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/Models/Collection_Models/Ref_No_Model.dart';
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class RefNoController {
  static String apiUrl =
      '${HTTPService.emrBaseURL}/flcommon/common/flhocoduecollectiondetails%20';

  Future<RefnoDueModel?> fetchDueData(
      String refno, BuildContext context) async {
    try {
      final response = await http.get(Uri.parse("$apiUrl$refno"));

      debugLog('appis iiss ---  $apiUrl$refno');
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        if (data['data']['due'] != null) {
          return RefnoDueModel.fromJson(
            data['data']['due'][0],
          );
        } else {
          throw Exception("No 'due' key in response");
        }
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      if (e is SocketException) {
        if (context.mounted) {
          // Navigate to another screen directly
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                   const ConnectionLost()), // Replace with your desired screen
          );
        }
      }
      return null;
    }
  }
}
