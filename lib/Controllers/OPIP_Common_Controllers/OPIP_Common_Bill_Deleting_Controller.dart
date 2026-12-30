
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

//hree financial year get completed--------------

class BillCardRemovelController {

   final String _baseUrl =
      '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave';

  // Method to remove bill cards using POST request
  Future<String?> removeBillCards({
    required int code,
    required int? hosuhospital,
    required int? hosufinancialyear,
    required int? sucompany,
    
    required int? hopapatient,
    required int? hoenspecimencollection,
    required int? hopacredit,
    required int? hopaconcession,
    required String cancelStatus,
    required int? cancelUserId,
    required String cancelDate,
    required String cancelReason,
    required String? departmentwiseconcession,
    required String? departmentwisecredit,
    required int? hopacorequisition,
    required double? refundamount,
    required BuildContext context,
    required String? tabname,
  }) async {
 
    debugLog('OPip common biiling Bill Deleting controller url is  === $_baseUrl');
    
      String optionname ='';

     if(tabname == 'Outpatient'){
         optionname = 'flhocooutpatient3';
     }else{
          optionname ='flhoenrequisition2';
     }
    
    try {
      // Constructing the body of the POST request
      final Map<String, dynamic> requestBody = {
        "option": optionname,
        "data": {
          'code': code,
         // 'hosuhospital': hosuhospital,
          'hosuhospital':sucompany,
          'hosufinancialyear': hosufinancialyear,
          'hopapatient': hopapatient,
          'hoenspecimencollection': hoenspecimencollection,
          'hopacredit': hopacredit,
          'hopaconcession': hopaconcession,
          'cancelstatus': cancelStatus,
          'canceluserid': cancelUserId,
          'canceldate': cancelDate,
          'cancelreason': cancelReason,
          'departmentwiseconcession': departmentwiseconcession,
          'departmentwisecredit': departmentwisecredit,
          'refundamount': refundamount,
          'hopacorequisition': hopacorequisition,
        }
      };
 
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json', // We are sending JSON
        },
        body: json.encode(requestBody), // Encoding the body to JSON
      );


      if (response.statusCode == 200) {
       
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        if (jsonResponse['success'] == true && jsonResponse['data'] != null) {
         
          
          // Return the 'code' field from the response as a string
          return jsonResponse['data']['code']?.toString(); // Return as String?
        } else {
          return null; // Return null if no valid data
        }
      } else {
        return null; // Return null if request failed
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
      return null; // Return null on error
    }
  }
}
