import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Services/HTTP_Service.dart';
import 'package:http/http.dart' as http;

class AdmisssionSaveController {
  Future<int?> submitAdmissionData({
    required BuildContext context,
    required String prfcatg,
    required int entryUserId,
    String? bedNo,
    String? ward,
    String? section,
    String? block,
    String? bedCategory,
    String? billingCategory,
    String? nomineeName,
    String? nomineeRelation,
    String? nomineeAddress,
    String? nomineePhone,
    String? payment,
    String? dueCeilingExceeding,
    String? concession,
    String? remarks,
  }) async {

    final url = Uri.parse(
        ''); //chang this

    final data = {
      "option": "floutpatient1",
      "data": {
      "prefCatg": prfcatg,
      "entryUserId":entryUserId,
      "bedNo": bedNo?.trim() ?? '',
      "ward": ward?.trim() ?? '',
      "section": section?.trim() ?? '',
      "block": block?.trim() ?? '',
      "bedCategory": bedCategory?.trim() ?? '',
      "billingCategory": billingCategory?.trim() ?? '',
      "nomineeName": nomineeName?.trim() ?? '',
      "nomineeRelation": nomineeRelation?.trim() ?? '',
      "nomineeAddress": nomineeAddress?.trim() ?? '',
      "nomineePhone": nomineePhone?.trim() ?? '',
      "payment": payment?.trim() ?? '',
      "dueCeilingExceeding": dueCeilingExceeding?.trim() ?? '',
      "concession": concession?.trim() ?? '',
      "remarks": remarks?.trim() ?? '',
      },
    };

    debugLog('📡 Admission save API URL: $url');

    try {
      // Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) =>const Center(child: CustomProgressIndicator()),
      );

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json; charset=utf-8',
        },
        body: jsonEncode(data),
      );

      final statusCode = response.statusCode;

      if (statusCode == 200) {
        final responseBody = jsonDecode(response.body) as Map<String, dynamic>;
         debugLog('✅ Admission Data Saved: ${response.body}');

        if (responseBody['success'] == true && responseBody['data'] != null) {
          return responseBody['data']['code'] as int?;
        } else {
           debugLog('⚠️ Admission save failed with response: ${response.body}');
          return null;
        }
      } else {
        return null;
      }
    } on SocketException catch (_) {
      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: Icons.wifi_off,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Network Error",
          subMessage:
              "No internet connection was found. Check your connection or try again.",
          color: Colors.red,
          duration: 3,
        );
      }
      return null;
    } catch (e) {
      return null;
    
    } finally {
      // Ensure the dialog is closed
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
