import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

Future<Uint8List> fetchBillReceiptPdf(
  String receiptId,
  String receiptType,
  BuildContext context, // Add BuildContext parameter for dialog
) async {
  final String baseUrl =
      //'${HTTPService().jasperbaseurl}/jrcommon/jrcommonreport/jrcommonreceiptprint';
      '${HTTPService.jasperbaseurl}/jrcommon/jrcommonbreport/jrcommonreceiptprint_test';

  try {
    // String url = '$baseUrl($receiptId,0,0,0,0,0,0,$receiptType,0)/0/BillReceipt';
    String url =
        '$baseUrl($receiptId,0,0,0,0,0,0,$receiptType,0)/0/BillReceiptNewHomes';
    debugLog('Jasper url of registration completed page: $url');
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
  }
}
