import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OP_BillScreen_Models/Concession_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;


class PatientConcessionController {

  Future<List<Concession>?> fetchconcession(int pid ,BuildContext context) async {
    final url = '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdwhopapatientconcessiondetail%20$pid,"O"';

    try {
      debugLog('OP billing Concession controller url is  ====  $url');

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
      
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
   
        // Check if the response data is empty
        if (jsonResponse['data'] is Map && jsonResponse['data'].isEmpty) {
          return null;
        }

        // Handle the case where `data` might contain an empty list or valid items
        final List<dynamic> jsonData = jsonResponse['data']['data'] ?? [];
             
        if (jsonData.isNotEmpty) {
          return jsonData.map((json) => Concession.fromJson(json)).toList();
        } else {
          return null;
        }
      } else {
        return null;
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
      } else {
       
      }
      return null;
    }
  }
}
