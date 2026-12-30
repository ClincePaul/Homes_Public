import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OPIP_Common_Models/OPIP_Common_CreditSplit.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class PatientCreditSplitsController {
  Future<List<DataModel>?> fetchPatientCreditSplits(
      int hopacredit, BuildContext context, String oporip) async {
    String url = '';
    if (oporip == 'Op') {
      url =
          '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdwhopapatientcreditdetails%20$hopacredit,"O","I"';
    }
    if (oporip == 'Ip') {
      url =
          '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flpbdwhopapatientcreditdetails%20$hopacredit,"I","I"';
    }

    try {
   
    debugLog('Credit Split controller URL: $url');
    
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {

        final Map<String, dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse['data'] == null) {
          return null;
        }

        // Wrap single item in list to match List<DataModel>
        List<DataModel> dataList = [];
        dataList.add(DataModel.fromJson(jsonResponse['data']));

        return dataList;
      } else {
        return null;
      }
    } catch (e) {
      if (e is SocketException && context.mounted) {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => const ConnectionLost()));
      }
      return null;
    }
  }
}
