import 'dart:convert'; // Import for encoding and decoding JSON data
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/IP_Consultation/ip_consultation_table.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class IPConsultationSaveController {
  Future<int?> subitIPConsultationSaveData({
    required BuildContext context,
    required int finanacialyeardata,
    required int sectiondata,
    required IpConsultModel? consultationData,
    required InpatientCardModel? searchPatientData,
    required LoginModel? user,
    required List<Map<String, dynamic>>? details,
    required String crediDueCash,
    required String remarks,
  }) async {
    final url = Uri.parse(
        '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave');

    debugLog('Ip consultation SAVE CONTROLLER url is === $url');

    final data = {
      "option": "flipconsultation1",
      "data": {
        "hosuhospital": sectiondata,
        "hosufinancialyear": finanacialyeardata,
        "hosuconcession": searchPatientData?.hosuconcession?.toInt() ?? 0,
        "hosuauthorisor": searchPatientData?.hosuauthorisor?.toInt() ?? 0,
        "hopapatient": searchPatientData?.hopapatient ?? 0,
        "hosudoctor":  consultationData?.data.hosudoctor ?? 0,
        "provisional": 0,
        "inpatientno": searchPatientData?.inpatientno ?? 0,
        "requisitiondate": searchPatientData?.requisitiondate?.toIso8601String() ?? '',
        "creditduecash": crediDueCash,
        "hosucredit": crediDueCash == 'C' ? 0 : searchPatientData?.hosucredit,
        "pasustaff": searchPatientData?.pasustaff ?? 0,
        "totalamount": consultationData?.data.investigationrate.toInt() ?? 0,
        "concessionamount": consultationData?.data.concessionamount.toInt() ?? 0,
        "requistionamount": consultationData?.data.receiptamount.toInt() ?? 0,
        "entryuserid": user?.data?.userdata.suuser ?? 0,
        "remarks": remarks,
        "hopaconcession": searchPatientData?.hopaconcession ?? 0,
        "hopacredit":  crediDueCash == 'C' ? 0 : searchPatientData?.hopacredit ?? 0,
        "consultaiontype": consultationData?.data.consultationtype ?? 0,
        "renewaldate": consultationData?.data.renewaldate ?? '',
        "detail": details ?? []
      }
    };

    debugLog('ip consultation saving datas  == ${jsonEncode(data)}');

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CustomProgressIndicator()),
      );

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json; charset=utf-8',
        },
        body: jsonEncode(data),
      );

      debugLog('HTTP Status Code: ${response.statusCode}');
      debugLog('HTTP Response Body: ${response.body}');

      Navigator.pop(context);

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body) as Map<String, dynamic>;
        if (responseBody['success'] == true && responseBody['data'] != null) {
          return responseBody['data']['code'] as int?;
        } else {
          debugLog('Unexpected response structure: $responseBody');
          return null;
        }
      } else {
        debugLog('Request failed with status: ${response.statusCode}');
        return null;
      }
    } catch (e, stackTrace) {
      Navigator.pop(context);

      debugLog('Exception occurred: $e');
      debugLog('Stack trace: $stackTrace');

      if (e is SocketException) {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.wifi_off,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Network Error ",
            subMessage: "No internet connection was found. Check your connection or try again",
            color: Colors.red,
            duration: 3,
          );
        }
      }

      return null;
    }
  }
}
