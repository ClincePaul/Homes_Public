import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/help/help_contents_model.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:http/http.dart' as http;

class HelpContentsController {
  Future<HelpContentsModel?> fetchHelpContents({
    required int optionCode,
    required BuildContext context,
  }) async {
    final int moduleNo = HTTPService.moduleNo;

    final String apiUrl =  //"http://192.168.1.161:9898/fladmisssioncommon/common/rnsuoptiondetailhelppolicyjson 0,4";
        "${HTTPService.emrBaseURL}/fladmisssioncommon/common/rnsuoptiondetailhelppolicyjson/$optionCode,$moduleNo";
  debugLog('api url of help = $apiUrl');
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(
          child: CustomProgressIndicator(),
        ),
      );
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return HelpContentsModel.fromJson(jsonData);
      }
      return null;
    } catch (e) {
      debugPrint("Help Contents Error : $e");
      return null;
    } finally {
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
