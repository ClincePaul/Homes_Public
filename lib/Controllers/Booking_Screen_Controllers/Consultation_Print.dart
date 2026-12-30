

import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

Future<Uint8List> fetchconsultationbillPdf(
  int hocoregistartion,
 
  BuildContext context, // Add BuildContext parameter for dialog
) async {
 
  final String baseUrl =
       "${HTTPService.jasperbaseurl}/jrcommon/jrcommonbreport/jrcommonreceiptprint($hocoregistartion,'R',0)/0/BillReceiptHomes";

   debugLog('consultation , booking , appointment jasper url  == $baseUrl');
  try {
     showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) =>const Center(child: CustomProgressIndicator()));
    String url = baseUrl;
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return response.bodyBytes;
    } else {
         CoreConsts().showCustomSnackBar(
                  leading: FontAwesomeIcons.exclamation,
                  context: context,
                  showCloseIcon: true,
                  borderColor: ColorConstants.brightRed,
                  message: "Whoops",
                  subMessage: "Failed to load bill receipt PDF. Please try again later.",
                  color: ColorConstants.brightRed,
                  duration: 3,
                );
      throw Exception('Failed to load PDF');
    }
  } catch (e) {

    rethrow; // Optionally rethrow the error if you want to handle it later
  }finally{
    Navigator.pop(context);
   
  }
}
