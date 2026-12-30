import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:http/http.dart' as http;

Future<Uint8List> fetchPostponeReceipts(
  BuildContext context,
  String pdf1Url,
) async {
  final String baseUrl = pdf1Url;

  try {
    debugLog('Jasper url of postpone receipt: $baseUrl');

    final response = await http.get(Uri.parse(baseUrl));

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
