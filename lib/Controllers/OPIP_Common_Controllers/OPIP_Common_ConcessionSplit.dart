import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OPIP_Common_Models/OPIP_Common_ConcessionSplit.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class PatientConcessionSplitController {
  Future<List<ConcessionDataModel>?> fetchPatientConcessionSplits(
      int hopaConcession, BuildContext context, String oporip) async {
    String url = '';

    if (oporip == 'Op') {
      url =
          '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdwhopapatientconcessiondetailsplit $hopaConcession,"O"';
    } else if (oporip == 'Ip') {
      url =
          '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdwhopapatientconcessiondetailsplit $hopaConcession,"I"';
    }

    try {
      debugLog('Concession Split Controller URL: $url');
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        debugLog('Concession Success: ${response.statusCode}');
        final Map<String, dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse['data'] == null) {
          return null;
        }

        final responseModel = ConcessionResponseModel.fromJson(jsonResponse);
        return responseModel.data;
      } else {
        debugLog('Concession Failed: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      debugLog('Concession Exception: $e');
      if (e is SocketException && context.mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ConnectionLost()),
        );
      }
      return null;
    }
  }
}
