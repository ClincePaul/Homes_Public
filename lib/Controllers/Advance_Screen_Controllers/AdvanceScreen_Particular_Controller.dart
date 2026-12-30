import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Advance_Models/Advance_Particular_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_screen.dart';
import 'package:http/http.dart' as http;

class InvestigationController {
  final String url =
      "${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdddwhosuinvestigationadvance";

  Future<List<Investigation>> fetchInvestigations(BuildContext context) async {
    try {
      debugLog('Advance Fund Screen particular controller url is : $url');

      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        if (responseData['success']) {
          var data = responseData['data'];

          if (data is Map && data.containsKey('data')) {
            var items = data[
                'data']; // Extract the nested 'data' field (which is a list)
            if (items is List) {
              return Investigation.fromJsonList(
                  items); // Return the list of investigations
            } else {
              throw Exception(
                  'Expected a list in the "data" field but got: ${items.runtimeType}');
            }
          } else {
            throw Exception(
                'Expected a map with an inner "data" field in the "data" field, but got: ${data.runtimeType}');
          }
        } else {
          throw Exception(
              'Failed to load investigations: ${responseData['message']}');
        }
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      if (e is SocketException) {
        if (context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                   const ConnectionLost()), // Replace with your desired screen
          );
        }
      }
      return [];
    }
  }
}
