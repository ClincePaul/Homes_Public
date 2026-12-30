import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Main_Table_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Selected_Item_Model.dart';
import 'package:homes/Models/Payment_Methode_Table_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class OpBillPreviewjasperController {
  Future<Uint8List?> submitpreviewBillData(
  BuildContext context,
  MainTableModel opipModel,
  double concessionAmount,
  PatientBillingCardModel patient,
  int hosufinancialyear,
  int sucompany,
  List<SelectedItem> billitems,
  LoginModel user,
  PaymentMethodTableModel payment,
 String creditduecash,
 int requestedConsultant,
 String requestedDoctorRemaeks,
) async {
  final url = Uri.parse(
      //'${HTTPService().jasperbaseurl}/pp-jasper/jrcommonpreport/jrcommonreceiptprintpreview/0/BillReceipt');
   '${HTTPService.jasperbaseurl}/jrcommon/jrdynamiccriteriareport/jrcommonreceiptprintpreviewV2/0/BillReceiptHomes');


  final data = {
    "data": {
      "patientno": "${patient.patientNo}",
      "patientname": patient.patientName.toString(),
      "housename": patient.houseName.toString(),
      "age": patient.ageYear,
      "sex": patient.sex.toString(),
      "mobileno": patient.mobileNo.toString(),
      // "hosudoctor": patient.hosuDoctor,
      "hosudoctor": requestedConsultant,
      "remarks":requestedDoctorRemaeks,
      "hosuconcession": patient.hosuConcession,
      "hosuauthorisor": patient.hosuAuthorisor,
      "hosucredit":patient.hosucredit,
      "creditduecash": creditduecash,
      "receiptdate": patient.receiptDate!.toIso8601String(),
      "pasustaff": patient.pasusStaff,
      "transactionno": patient.transactionNo,
      "receiptamount": opipModel.opipreceiptamount.toInt(),
      "outpatient_code": patient.outpatientCode,
      "totalamount": opipModel.totalamount.toInt(),
      "concessionamount": opipModel.totalConcessionValue.toInt(),
      "departmentcredit": opipModel.totalCredit.toInt(),
      "investigationprocedure": patient.investigationProcedure.toString(),
      "hosufinancialyear": hosufinancialyear,
      "hosuhospital": sucompany,
      "entryuserid": user.data!.userdata.suuser ?? 0,
      "agemonth": patient.ageMonth,
      "ageday": patient.ageDay,
      "permanentconcession": patient.permanentConcession.toString(),
      "concession_fromdate": patient.concessionFromDate!.toIso8601String(),
      "concession_todate": patient.concessionToDate!.toIso8601String(),
      "concessionnature": patient.concessionNature.toString(),
      "hopaconcession": patient.hopaConcession,
      "hopacredit": patient.hopaCredit,
      "concession_departmentwise": patient.concessionDepartmentWise.toString(),
      "packageactivated": patient.packageActivated.toString(),
      "hopapatient": patient.hoPaPatient,
      "cardamount": payment.cardamount.round(),
      "upiamount": payment.upiamount.round(),
      "netbankingamount": payment.netbankingamount.round(),
      "cashamount": payment.cashamount.round(),
      "totaltaxamount":opipModel.totalTaxAmount,
      "detail": billitems,
      "cashpaymentmethod": payment.cashamount > 0 ? "C" : "",
      "upipaymentmethod": payment.upiamount > 0 ? "U" : "",
      "cardpaymentmethod": payment.cardamount > 0 ? "D" : "",
      "netbankingpaymentmethod": payment.netbankingamount > 0
              ? "N"
              : "",
      "upitransactionid": payment.upitransactionid,
      "upibankname": payment.upibankname,
      "upiremarks": payment.upiremarks,
      "cardtransactionid": payment.cardtransactionid,
      "cardbankname": payment.cardbankname,
      "cardremarks": payment.cardremarks,
      "netbankingtransactionid": payment.netbankingtransactionid,
      "netbankingbankname": payment.netbankingbankname,
      "netbankingremarks": payment.netbankingremarks,
    }
  };


  debugLog('op bill preview jasper controller url  == $url');
  debugLog('op bill preview jasper  == $data');
  try {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>const Center(child: CustomProgressIndicator()),
    );

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json; charset=utf-8',
      },
      body: jsonEncode(data),
    );

    Navigator.pop(context); // Hide dialog after response

    if (response.statusCode == 200) {
      // Directly return raw PDF bytes (Uint8List)
      return response.bodyBytes;
    } else {
      // Handle failure
      CoreConsts().showCustomSnackBar(
        context: context,
        message: "Failed to generate PDF. Status code: ${response.statusCode}",
        color: Colors.red,
      );
      return null;
    }
  } catch (e) {
    Navigator.pop(context);

    if (e is SocketException && context.mounted) {
      CoreConsts().showCustomSnackBar(
        leading: Icons.wifi_off,
        context: context,
        showCloseIcon: true,
        borderColor: ColorConstants.brightRed,
        message: "Network Error",
        subMessage:
            "No internet connection was found. Check your connection or try again",
        color: Colors.red,
        duration: 3,
      );
    } else {
      CoreConsts().showCustomSnackBar(
        context: context,
        message: "Unexpected error occurred",
        color: Colors.red,
      );
    }
    return null;
  }
}
}
