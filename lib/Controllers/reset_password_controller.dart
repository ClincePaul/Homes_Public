import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/login_folder/Login_Screen.dart';
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

Future<String?> postPasswordReset({
  required String oldPassword,
  required String newPassword,
  required String retypePassword,
  required String userid,
  required BuildContext context,
}) async {
  final url = Uri.parse('${HTTPService.emrBaseURL}/patientportal/RnSave');

  final body = {
    "group": {
      "option": "suuserforgetpassword1",
      "userid": userid,
      "oldpass": oldPassword,
      "newpass": newPassword,
      "confirmpass": retypePassword,
    }
  };
  showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CustomProgressIndicator()));

  try {
    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );

    debugLog('password changing post url is   == ${url}');
    debugLog('password changing posting datas are  == ${jsonEncode(body)}');

    if (response.statusCode == 200) {
      Navigator.pop(context);

      final decoded = jsonDecode(response.body);

      // Check if top-level message is "SUCCESS"
      if (decoded["message"] == "SUCCESS") {
        final nestedResponse = decoded["data"];
        if (nestedResponse != null) {
          // Return the nested response as a JSON string
          return jsonEncode(nestedResponse);
        }
      }
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => LoginPage(section: false)));
    } else {
       debugLog("❌ Server responded with ${response.statusCode}: ${response.body}");
    }
  } catch (e) {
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
    } else {}
  } finally {
    Navigator.pop(context);
  }

  // Return null if something went wrong
  return null;
}
