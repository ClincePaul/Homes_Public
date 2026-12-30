
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

Future<void> labelCardApiPrinting(BuildContext context,
    Map<String, dynamic> properties, String printerName) async {
  //final url = Uri.parse('${HTTPService.emrBaseURL}/flpdf/printfile');
   final url = Uri.parse('${HTTPService.emrBaseURL}/flzplprint/api/print');

   debugLog('labelcard url is == $url');
  try {
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(properties),
    );
     debugLog('labelcard response body  is == ${response.body}');
  

    if ((response.statusCode == 201 || response.statusCode == 200) &&
        context.mounted) {
      final data = jsonDecode(response.body);
      CoreConsts().showCustomSnackBar(
        leading: Icons.check_circle,
        context: context,
        message: 'Printed Successfully',
        subMessage: '✅ File: ${data['heading1']}\nPrinter: ${data['heading2']}',
        color: Colors.green,
      );
    } else if (context.mounted) {
      CoreConsts().showCustomSnackBar(
        leading: FontAwesomeIcons.triangleExclamation,
        context: context,
        message: 'Print Failed',
        subMessage: 'Failed to print PDF data',
        color: Colors.red,
      );
    }
  } catch (e) {
    debugLog('🔥 Error in print API: $e');
  }
}
