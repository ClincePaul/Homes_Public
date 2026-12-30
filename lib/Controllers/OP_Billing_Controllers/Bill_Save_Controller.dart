import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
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

// 122.15.161.229:9494
class PatientBillingSaveController {
  // Utility function to parse amount or return 0 if parsing fails
  int parseAmount(String amount) => int.tryParse(amount) ?? 0;

  Future<int?> submitBillData(
      BuildContext context,
      //  double totalAmount,
      MainTableModel opipModel,
      PatientBillingCardModel patient,
      int hosufinancialyear,
      int sucompany,
      //  double reciptAmount,
      List<SelectedItem> billitems,
      LoginModel user,
    PaymentMethodTableModel payment,
      String creditduecash,
      int requestedConsultant,
       String requestedDoctorRemaeks,
      ) async {



    final url = Uri.parse(
        '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave');

    final data = {
      "option": "floutpatient1V2", //floutpatient1
      "data": {
        "patientno": "${patient.patientNo}",
        "patientname": patient.patientName.toString(),
        "housename": patient.houseName.toString(),
        "age": patient.ageYear,
        "sex": patient.sex.toString(),
        "mobileno": patient.mobileNo.toString(),
        "hosudoctor": requestedConsultant,
        "remarks":requestedDoctorRemaeks,
        "hosuconcession": patient.hosuConcession,
        "hosucredit":patient.hosucredit,
        "hosuauthorisor": patient.hosuAuthorisor,
        "creditduecash": creditduecash, //-----------------------
        "receiptdate": patient.receiptDate!.toIso8601String(),
        "pasustaff": patient.pasusStaff,
        "transactionno": patient.transactionNo,
        //"receiptamount": totalAmount.toInt(),
        "receiptamount": opipModel.opipreceiptamount.toInt(), //totalcash
        "outpatient_code": patient.outpatientCode,
        //"totalamount": totah.toInt(),
        "totalamount": opipModel.totalamount.toInt(),
        "concessionamount": opipModel.totalConcessionValue.toInt(),
        "departmentcredit": opipModel.totalCredit.toInt(),
        "investigationprocedure": patient.investigationProcedure.toString(),
        //"hosuhospital": patient.hosuHospital,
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
        //"packageactivated": "N",
        "hopapatient": patient.hoPaPatient,
        "cardamount": payment.cardamount,
        "upiamount": payment.upiamount,
        "netbankingamount": payment.netbankingamount,
        //"chequeamount": chequeAmounttoint,
        "cashamount": payment.cashamount,

        "totaltaxamount":opipModel.totalTaxAmount,
        "detail": billitems,
        "cashpaymentmethod":payment.cashamount > 0 ? "C" : "",
        "upipaymentmethod":payment.upiamount > 0 ? "U" :"",
        "cardpaymentmethod":payment.cardamount > 0 ? "D" : "",
        "netbankingpaymentmethod":payment.netbankingamount > 0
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



        //   "cashpaymentmethod":(opipModel.paymentMethod?.cashamount ?? 0) > 0 ? "C" : "",
        // "upipaymentmethod":(opipModel.paymentMethod?.upiamount ?? 0) > 0 ? "U" :"",
        // "cardpaymentmethod":(opipModel.paymentMethod?.cardamount ?? 0) > 0 ? "D" : "",
        // "netbankingpaymentmethod":(opipModel.paymentMethod?.netbankingamount ?? 0) > 0
        //         ? "N"
        //         : "",
        // "upitransactionid": opipModel.paymentMethod?.upitransactionid,
        // "upibankname": opipModel.paymentMethod?.upibankname,
        // "upiremarks": opipModel.paymentMethod?.upiremarks,
        // "cardtransactionid": opipModel.paymentMethod?.cardtransactionid,
        // "cardbankname": opipModel.paymentMethod?.cardbankname,
        // "cardremarks": opipModel.paymentMethod?.cardremarks,
        // "netbankingtransactionid": opipModel.paymentMethod?.netbankingtransactionid,
        // "netbankingbankname": opipModel.paymentMethod?.netbankingbankname,
        // "netbankingremarks": opipModel.paymentMethod?.netbankingremarks,
      }
    };

    log(jsonEncode(data.toString()));

    debugLog('OP BILLING SAVE CONTROLLER URL IS  === $url');


    try {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(child: CustomProgressIndicator()));

      final response = await http.post(
        url,
        headers: {
          // 'Content-Type': 'application/json',
          'Content-Type': 'application/json; charset=utf-8'
        },
        body: jsonEncode(data),
      );
      debugLog('response body is  = ${response.body}');
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body) as Map<String, dynamic>;
        Navigator.pop(context);
        if (responseBody['success'] == true && responseBody['data'] != null) {
          return responseBody['data']['code'] as int?;
        } else {
          Navigator.pop(context);
          return null;
        }
      } else {
        Navigator.pop(context);
        return null;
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
      return null;
    }
  }
}
