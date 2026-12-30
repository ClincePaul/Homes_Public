// import 'dart:convert';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:homes/Global_Widgets/notifications/core_consts.dart';
// import 'package:homes/Services/Http_Service.dart' show HTTPService;
// import 'package:http/http.dart' as http;

// class EntryPassSaveController {
//   /// Save entry pass and return the response as Uint8List (e.g., PDF bytes)
//   Future<Map<String, dynamic>?> saveEntryPass(
//       BuildContext context, Map<String, dynamic> saveDatas) async {
//    String apiUrl = ' "${HTTPService.emrBaseURL}/patientportal/RnSave"'; // replace with your actual API
 

//     try {
//       final response = await http.post(
//         Uri.parse(apiUrl),
//         headers: {
//           'Content-Type': 'application/json', // sending JSON
//         },
//         body: json.encode(saveDatas),
//       );
//       if (response.statusCode == 200) {
//         final responseBody = json.decode(response.body);
//         return responseBody;
//       } else {
//         if (context.mounted) {
//           CoreConsts().showCustomSnackBar(
//             context: context,
//             showCloseIcon: true,
//             borderColor: Colors.redAccent,
//             message: "Save Failed",
//             subMessage: "Failed to save data",
//             color: Colors.red.shade400,
//             duration: 3,
//           );
//         }

//         return null;
//       }
//     } catch (e) {
//       if (context.mounted) {
//         CoreConsts().showCustomSnackBar(
//           context: context,
//           showCloseIcon: true,
//           borderColor: Colors.redAccent,
//           message: "Save Failed",
//           subMessage: "Failed to save data",
//           color: Colors.red.shade400,
//           duration: 3,
//         );
//       }
//       return null;
//     }
//   }
// }



import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Payment_Methode_Table_Model.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class EntryPassSaveController {
  /// Save entry pass and return JSON response as Map
  Future<Map<String, dynamic>?> saveEntryPass(
      BuildContext context, Map<String, dynamic> saveDatas , PaymentMethodTableModel payment,) async {
    // ✅ Correct API URL (remove extra quotes)
    final String apiUrl =
        "${HTTPService.emrBaseURL}/patientportal/RnSave";

   debugLog('emergency pass save url is  == $apiUrl');
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json', // sending JSON
        },
        body: json.encode(saveDatas),
      );
   
  

      if (response.statusCode == 200) {
        // ✅ Decode JSON to Map
        final Map<String, dynamic> responseBody =
            json.decode(response.body);
 
        return responseBody;
      } else {
        // Show SnackBar for error
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            showCloseIcon: true,
            borderColor: Colors.redAccent,
            message: "Save Failed",
            subMessage: "Failed to save data",
            color: Colors.red.shade400,
            duration: 3,
          );
        }
        return null;
      }
    } catch (e) {
      // Show SnackBar for exception
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          context: context,
          showCloseIcon: true,
          borderColor: Colors.redAccent,
          message: "Save Failed",
          subMessage: "An error occurred while saving data",
          color: Colors.red.shade400,
          duration: 3,
        );
      }
      return null;
    }
  }
}