import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class AdditionalInfoDialoguebox {

  /// Fetches dropdown info and returns a list of items
  Future<List<Map<String, dynamic>>> fetchAddInfos(
      BuildContext context, int passingCode , bool isWard) async {
      String procedureName = '';
        if(isWard == true){
           procedureName ='flladropdownward';
        }else{
           procedureName ='flladropdown';
        }
    final String apiUrl =
        '${HTTPService.jasperbaseurl}/flcommon/common/$procedureName%20$passingCode';
    debugLog('additional info url is  == $apiUrl');

    try {
      // show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CustomProgressIndicator()),
      );

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        if (decoded is Map<String, dynamic> &&
            decoded['data'] != null &&
            decoded['data']['data'] is List) {
          final List<dynamic> rawList = decoded['data']['data'];
          return rawList.cast<Map<String, dynamic>>();
        }
      }

      return [];
    } catch (e) {
      debugLog('Error fetching dropdown data: $e');
      return [];
    } finally {
      // always close the loading dialog
      Navigator.of(context).pop();
    }
  }
}
