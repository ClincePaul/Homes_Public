import 'dart:convert'; // Import for encoding and decoding JSON data
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class PrinterListSaveController {
  Future<int?> submitPrinterList(
    BuildContext context,
    int hosuavailableprinter,
    String printername,
    LoginModel user,
  ) async {
   
    final url = Uri.parse(
        '${HTTPService.emrBaseURL}/patientportal/RnSave');
 
    debugLog('PRINTER LIST SAVE CONTROLLER url is === $url');

    final data = {
      "group": {
        "option": "hosuuseravailableprinter1",
        "suuser": user.data?.userdata.suuser ?? 0,
        "hosuavailableprinter": hosuavailableprinter,
        "printername": printername,
      }
    };

    debugLog('printer list saving datas  == ${jsonEncode(data)}');
    try {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(child: CustomProgressIndicator()));

      // Make a POST request to the API endpoint with the data
      final response = await http.post(
        url,
        headers: {
          'Content-Type':
              'application/json; charset=utf-8', // Specify JSON content type
        },
        body: jsonEncode(
            data), // Encode the data as JSON in the body of the request
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body) as Map<String, dynamic>;
        Navigator.pop(context);
        if (responseBody['success'] == true && responseBody['data'] != null) {
          return responseBody['data']['code']
              as int?; // Return the code from the response data
        } else {
          return null;
        }
      } else {
        Navigator.pop(context);
        return null; // Return null if the request fails
      }
    } catch (e) {
      Navigator.pop(context);
      if (e is SocketException) {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.wifi_off,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Network Error ",
            subMessage:
                "No internet connection was found. Check your connection or try again",
            color: Colors.red,
            duration: 3,
          );
        }
      } else {}
      return null; // Return null if an exception occurs
    }
  }
}
