import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;

import 'package:http/http.dart' as http;

class ConcessionAllocationSave {
  Future<int> concessionAllocationSave({
    required BuildContext context,
    required hopapatient, //patient code
    required datavalueofconcession,
    required LoginModel user,
  }) async {
    String apiUrl =
        '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave';
    try {
      final Map<String, dynamic> groups = {
        "option": "flhopaconcessionchanging2",
        "data": {
          'HoPaConcession': 0,
          'HoPaPatient': hopapatient,
          'InpatientNo': 0,
          'HoSuConcession': datavalueofconcession,
          'HoSuAuthorisor': 0,
          'EntryUserID': user.data?.userdata.suuser,
        }
      };
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(child: CustomProgressIndicator()));

      final http.Response response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(groups),
      );
      if (response.statusCode == 200) {
        Navigator.pop(context);
        // Optionally parse response body if needed
        final responsebody = json.decode(response.body);
        final code = responsebody['data']['code'];
        return code;
      } else {
        Navigator.pop(context);
        // Handle other status codes if needed
        return response.statusCode;
      }
    } catch (e) {
      Navigator.pop(context);
      rethrow;
    }
  }
}
