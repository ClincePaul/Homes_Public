// import 'dart:convert';
// import 'dart:io';

// import 'package:homes/Models/Due_Models/Due_Type_Drop_Model.dart';
// import 'package:homes/View/connectionlost_Screen.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';

// class DueDropdownController {
//   Future<TypeDropdownModel?> fetchdata(BuildContext context) async {
//     String api = 'http://192.168.1.3:9494/flcommon/common/flladropdown%2056';
//     try {
//       final response = await http.get(Uri.parse(api));

//       if (response.statusCode == 200) {
//         final jsonresponse = jsonDecode(response.body);
//         return TypeDropdownModel.fromjson(jsonresponse['data']);
//       } else {
//         throw Exception('Failed to load data');
//       }
//     } catch (e) {

//       if (e is SocketException) {
//         if (context.mounted) {
//           // Navigate to another screen directly
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(
//                 builder: (context) =>
//                     ConnectionLost()), // Replace with your desired screen
//           );
//         }
//       }
//       return null;
//     }
//   }
// }


import 'dart:convert';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
 
class DueDropdownController { 
  Future<List<Map<String,dynamic>>?> fetchdata(BuildContext context) async {
    String api = '${HTTPService.emrBaseURL}/flcommon/common/flladropdown%2056';
    try {
      final response = await http.get(Uri.parse(api));
      debugLog('Due drop down url is  ==  $api');
      if (response.statusCode == 200) {
        final jsonresponse = jsonDecode(response.body);
                final List dataList =
            jsonresponse['data']['data']; // 👈 FIX HERE

        return dataList
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) { 
      return null;
    }
  }
}