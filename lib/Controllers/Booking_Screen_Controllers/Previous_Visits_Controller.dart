
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class PreviousvisitsController {
  final baseUrl = HTTPService.emrBaseURL;

  Future<List<Map<String,dynamic>>> previousVisitsofpatient({required int hoPaPatient, required int hoSuConsultant, required BuildContext context,}) async {
    try {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) =>const Center(child: CustomProgressIndicator()));

     String apiUrl = "$baseUrl/flcommon/common/flpatientconsultantdetails%20$hoPaPatient,$hoSuConsultant";

      debugLog('previous visits of patient under a perticular doctor url is -----------  : $apiUrl');

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        Navigator.pop(context);
        final jsonData = json.decode(response.body);
         var consultationlist = jsonData['data']['consultation'];
         var admissionlist = jsonData['data']['admissiondetails'];
         var bookinglist =jsonData['data']['appointment'];



         final List<Map<String,dynamic>> dataList = [
          {"consult" :consultationlist} , 
          {"admit":admissionlist} , 
          {"book":bookinglist}
         ];
     
        
       
        
        

        return dataList;
      } else {
         Navigator.pop(context);
        // If the server responds with an error
        throw Exception('Failed to load patients: ${response.statusCode}');
      }
    } catch (e) {
      // Navigator.pop(context);
     
      if (e is SocketException) {

        if (context.mounted) {
       
          // Navigate to another screen directly
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    ConnectionLost()), // Replace with your desired screen
          );
        }
      }
       else if (e is FormatException || e is TypeError) {
         Navigator.pop(context);

        throw Exception("no patient found");
      } else {
         Navigator.pop(context);
        throw Exception("no patient found");
      }
         return [];
    }
  }
  }