
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/IP_Billing_Models/ip_maintable_model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/IP_Billing_Models/Ip_SelectedItem.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class IPBillPreviewjasperController {
  Future<Uint8List?> submitpreviewIPBillData(
    BuildContext context,
    IpMainTableModel ipScreenmodel,
    double concessionAmount,
    InpatientCardModel patient,
    LoginModel user,
    int hosufinancialyear, //---------------if ipbill save didnt work maybe he is the one who makes the issue
    int sucompany,
    List<IPSelectedItem> billitems,
    String ipcreditduecash,
    int requestedConsultant,
    String requestedDoctorRemaeks,
   int babyHopapatient,

  ) async {
    final url = Uri.parse(

  '${HTTPService.jasperbaseurl}/jrcommon/jrdynamiccriteriareport/jrcommonreceiptprintpreviewV2/0/BillReceiptHomes');

    debugLog('ip bill preview jasper controller url is === $url');

    final data = {
      "data": {
        "code": patient.code,
        "hosuconcession": patient.hopaconcession,
        "hosuauthorisor": patient.hosuauthorisor,
        "hopaprovisional": patient.hopaprovisional,
        "hosudoctor": requestedConsultant,
        "remarks":requestedDoctorRemaeks,
        "hopapatient":patient.hopapatient,
        "patientno": patient.patientno,
        "inpatientno": patient.inpatientno,
        "requisitionstatus": patient.requisitionstatus,
        "creditduecash": ipcreditduecash,
        "hosucredit": patient.hosucredit,
        "totalamount":ipScreenmodel.iptotalamount,
        "receiptamount": ipScreenmodel.ipreceiptamount,
        "concessionamount": ipScreenmodel.iptotalConcessionValue,
        "requisitionamount": ipScreenmodel.ipreceiptamount,
        "entryuserid": user.data!.userdata.suuser ?? 0,
        "hosuward": patient.hosuward,
        "hosubedcategory": patient.hosubedcategory,
        "hosubed": patient.hosubed,
        "admitteddate": patient.admitteddate,
        "patientname": patient.patientname,
        "ageyear": patient.ageyear,
        "sex": patient.sex,
        "billingbedcategory": patient.billingbedcategory,
        "investigationprocedure": patient.investigationprocedure,
        "hosufinancialyear": hosufinancialyear,
        "hosuhospital": sucompany,
        "agemonth": patient.agemonth,
        "ageday": patient.ageday,
        "hoenrequisition": patient.hoenrequisition,
        "cancelstatus": patient.cancelstatus,
        "canceluserid": patient.canceluserid,
        "canceldate": patient.canceldate?.toIso8601String(),
        "cancelreason": patient.cancelreason,
        "concessionnature": patient.concessionnature,
        "hopaconcession": patient.hopaconcession,
        "hopacredit": patient.hopacredit,
        "departmentwiseconcession": patient.departmentwiseconcession,
        "permanentcredit": patient.permanentcredit,
        "creditfromdate": patient.creditfromdate?.toIso8601String(),
        "credittodate": patient.credittodate?.toIso8601String(),
        "permanentconcession": patient.permanentconcession,
        "concessionfromdate": patient.concessionfromdate?.toIso8601String(),
        "concessiontodate": patient.concessiontodate?.toIso8601String(),
        "hopacorequisition": patient.hopacorequisition,
        "creditclaimstatus": patient.creditclaimstatus,
        "patientcode": patient.patientcode,
        "credittype": patient.credittype ?? "",
         "baby" :babyHopapatient != 0 ? 'Y' : 'N', 
        "babyhopapatient" : babyHopapatient,
        "detail": billitems // List of billing items
      }
    };

     debugLog('ip bill preview jasper controller url is === $data');


    try {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(child: CustomProgressIndicator()));

      // Make a POST request to the API endpoint with the data
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json; charset=utf-8',
        },
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
         Navigator.pop(context);
        return response.bodyBytes;
        // Return the code from the response data
      } else {
         Navigator.pop(context);
        return null; // Return null if response structure is unexpected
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
      } else {
         Navigator.pop(context);
      }
      // Log any exception that occurs during the request

      return null; // Return null if an exception occurs
    }
  }
}
