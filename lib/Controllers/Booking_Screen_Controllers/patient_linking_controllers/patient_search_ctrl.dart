// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:homes/Global_Widgets/debug_Print.dart';
// import 'package:homes/Models/Patient_Card_Model.dart';
// import 'package:homes/Services/Http_Service.dart' show HTTPService;
// import 'package:homes/View/connectionlost_Screen.dart';
// import 'package:http/http.dart' as http;

// class LinkedPatientController {
//   Future<List<PatientCardModel>> fetchLinkedPatientSearch({
//     required String searchValue,
//     required BuildContext context,
//     bool? forAyurveda = false,
//   }) async {
//     String baseUrl = '';
//     if (forAyurveda == true) {
//       baseUrl = HTTPService.linkedHospitalTwoDomain;
//     } else {
//       baseUrl = HTTPService.linkedHospitalOneDomain;
//     }

//     try {
//       String phoneNumber = '0';
//       String patientId = '0';
//       String constParameter = "176";

//       // Determine if searchValue is a phoneNumber or patientId based on length
//       if (searchValue.length == 10 && int.tryParse(searchValue) != null) {
//         // phoneNumber = searchValue;
//         phoneNumber = '0';
//       } else {
//         patientId = searchValue;
//       }
//       // Construct the API URL directly

//       // String paUrl = '$baseUrl/flcommon/common/fllapatients';
//       String paUrl = '$baseUrl/flcommonsearch/common/fllapatientsV2';
//       String apiUrl = '$paUrl%20$phoneNumber,$patientId,$constParameter';

//       debugLog('Linked patient search url is  -----------  : $apiUrl');
//       final response = await http.get(Uri.parse(apiUrl));
//       if (response.statusCode == 200) {
//         final jsonData = json.decode(response.body);
//         final dataList = jsonData['data']['datalist'] as List<dynamic>;
//         // Map each item in datalist to a PatientCardModel object using PatientCardModel.fromJson constructor
//         List<PatientCardModel> patients = dataList.map((json) {
//           return PatientCardModel.fromJson(json);
//         }).toList();
//         return patients;
//       } else {
//         // If the server responds with an error
//         throw Exception('Failed to load patients: ${response.statusCode}');
//       }
//     } catch (e) {
//       if (e is SocketException) {
//         if (context.mounted) {
//           // Navigate to another screen directly
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//                 builder: (context) =>
//                     const ConnectionLost()), // Replace with your desired screen
//           );
//         }
//       } else if (e is FormatException || e is TypeError) {
//         throw Exception("no patient found");
//       } else {
//         throw Exception("no patient found");
//       }
//       return [];
//     }
//   }
// }


import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class LinkedPatientController {
  Future<List<PatientCardModel>> fetchLinkedPatientSearch({
    required String searchValue,
    required BuildContext context,
  }) async {
    final String baseUrl = HTTPService.linkedHospitalToDomain;

    try {
      String phoneNumber = '0';
      String patientId = '0';
      const String constParameter = "176";

      // Search by Patient ID
      if (searchValue.length == 10 && int.tryParse(searchValue) != null) {
        phoneNumber = '0';
      } else {
        patientId = searchValue;
      }

      final String apiUrl =
          '$baseUrl/flcommonsearch/common/fllapatientsV2%20$phoneNumber,$patientId,$constParameter';

      debugLog('Linked patient search url: $apiUrl');

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode != 200) {
        throw Exception(
            'Failed to load patients. Status Code: ${response.statusCode}');
      }

      final Map<String, dynamic> jsonData = jsonDecode(response.body);

      final data = jsonData['data'];

      // No data section
      if (data == null) {
        return [];
      }

      // No datalist (No Patient Found response)
      if (data['datalist'] == null) {
        return [];
      }

      final List<dynamic> dataList = data['datalist'];

      // Empty datalist
      if (dataList.isEmpty) {
        return [];
      }

      return dataList
          .map(
            (item) =>
                PatientCardModel.fromJson(Map<String, dynamic>.from(item)),
          )
          .toList();
    } on SocketException {
      if (context.mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const ConnectionLost(),
          ),
        );
      }
      return [];
    } catch (e) {
      debugLog('Linked patient search error: $e');
      throw Exception('Failed to search patient.');
    }
  }
}