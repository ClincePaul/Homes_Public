// import 'dart:convert';
// import 'package:homes/Models/Patient_Model.dart';
// import 'package:homes/Services/Http_Service.dart';
// import 'package:http/http.dart' as http;

// class quickSearchSaveController{
//   Future<Patient>  fetchQuickSearchPatients(Map<String , dynamic> searchFields) async{

//   final String apiUrl = '${HTTPService.emrBaseURL}/emrsaveresponse/RnResponse';

//   try{
//     // final response = await http.get(Uri.parse(apiUrl));

//      final response = await http.post(
//         Uri.parse(apiUrl),
//         headers: {'Content-Type': 'application/json'},
//         body: json.encode(searchFields),
//       );
//   
//      if(response.statusCode == 200){
//          final responseBody = json.decode(response.body);
//          return Patient.fromJson(responseBody);
//      }else{
//       throw Exception('error');
//      }

//   }catch(e){
//        rethrow;
//   }

//   }
// }

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart';
import 'package:http/http.dart' as http;

class QuickSearchSaveController {
  Future<List<Map<String, dynamic>>> fetchQuickSearchPatients(
    BuildContext context,
    Map<String, dynamic> searchFields,
  ) async {
    final String apiUrl =
        '${HTTPService.emrBaseURL}/emrsaveresponse/RnResponse';

    bool isDialogOpen = false;

    try {
      // Show loading dialog
      isDialogOpen = true;
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CustomProgressIndicator()),
      );

      final response = await http
          .post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(searchFields),
      )
          .timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          if (context.mounted) {
            CoreConsts().showCustomSnackBar(
              context: context,
              borderColor: ColorConstants.brightOrange,
              message: "Request Timeout",
              subMessage: "Request timed out after 30 seconds.",
              color: ColorConstants.brightOrange,
              duration: 3,
            );
          }
          throw TimeoutException("Request timed out after 30 seconds");
        },
      );

  
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);

        // Extract only the patient list
        final List<dynamic> patients =
            responseBody['data']?['response']?['patientsearch'] ?? [];

        // Ensure it's a List<Map<String, dynamic>>
        return patients.map((e) => Map<String, dynamic>.from(e)).toList();
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            borderColor: ColorConstants.brightRed,
            message: "Server Error",
            subMessage:
                "Server error (${response.statusCode}). Please try again.",
            color: ColorConstants.brightRed,
            duration: 3,
          );
        }
        return [];
      }
    } on SocketException {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.wifi_off,
          context: context,
          borderColor: ColorConstants.brightRed,
          message: "Network Error",
          subMessage: "No internet connection. Please check your network.",
          color: ColorConstants.brightRed,
          duration: 3,
        );
      }
      return [];
    } catch (e) {
      // Optional: log the error
      return [];
    } finally {
      if (isDialogOpen && context.mounted) {
        Navigator.of(context, rootNavigator: true).pop();
      }
    }
  }
}
