import 'dart:convert';  // Import for encoding and decoding JSON data
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/IP_Billing_Models/Ip_SelectedItem.dart';
import 'package:homes/Models/IP_Billing_Models/ip_maintable_model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;
 // Import for making HTTP requests

/// A controller class for managing and submitting patient billing data.
class PatientBillingSaveController {
  
  /// Parses a string amount to an integer. Defaults to 0 if parsing fails.
  ///
  /// [amount] The string representing the amount to be parsed.
  /// 
  /// Returns an integer value of the amount.
  int parseAmount(String amount) => int.tryParse(amount) ?? 0;

  /// Submits the billing data to a specified API endpoint.
  ///
  /// [totalAmount] The total amount to be billed.
  /// [concessionAmount] The amount of concession applied.
  /// [patient] An instance of [InpatientCardModel] containing patient details.
  /// [reciptAmount] The receipt amount (though it seems unused in the current implementation).
  /// [billitems] A list of [IPSelectedItem] representing individual billing items.
  /// [investigationAmountTotal] Total amount for investigations.
  /// 
  /// Returns an [int] representing the submitted code if successful, otherwise returns [null].
  Future<int?> submitBillData(
    BuildContext context,
    IpMainTableModel ipScreenmodel,
    double concessionAmount,
    InpatientCardModel patient,
    LoginModel user,
    int hosufinancialyear, //---------------if ipbill save didnt work maybe he is the one who makes the issue
    int sucompany,
    List<IPSelectedItem> billitems,
    String creditDueCash,
   int requestedConsultant,
  String requestedDoctorRemaeks,
   int babyHopapatient,
  ) async {
   

    final url = Uri.parse(
       // 'http://122.15.161.229:9494/fladmissioncommonsave/fladmissionsave');
     '${HTTPService.emrBaseURL}/fladmissioncommonsave/fladmissionsave');
    
      debugLog('Ip billing BILL SAVE CONTROLLER url is === $url');
    final data = {
      "option": "flrequisition1",  // Operation option identifier
      "data": {
        "code": patient.code,
        "hosuconcession": patient.hopaconcession,
        "hosuauthorisor": patient.hosuauthorisor,
        "hopaprovisional": patient.hopaprovisional,
        "hosudoctor": requestedConsultant,
        "remarks":requestedDoctorRemaeks,
        "patientno": patient.patientno,
        "inpatientno": patient.inpatientno,
        "requisitionstatus": patient.requisitionstatus,
        "accountdate": patient.accountdate?.toIso8601String(),
        "requisitiondate": patient.requisitiondate?.toIso8601String(),
        "creditduecash":creditDueCash,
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
        "hosufinancialyear":hosufinancialyear,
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
        "credittype": patient.credittype??"",
        "baby" :babyHopapatient != 0 ? 'Y' : 'N', 
        "babyhopapatient" : babyHopapatient,
        "detail": billitems  // List of billing items
      }
    };
   debugLog('ip saving datas  == $data');
    try {
     
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(child: CustomProgressIndicator()));

      // Make a POST request to the API endpoint with the data
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json; charset=utf-8',  // Specify JSON content type
        },
        body: jsonEncode(data),  // Encode the data as JSON in the body of the request
      );


      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body) as Map<String, dynamic>;
          Navigator.pop(context);
      
        if (responseBody['success'] == true && responseBody['data'] != null) {
          return responseBody['data']['code'] as int?;  // Return the code from the response data
        } else {
         
          return null;  // Return null if response structure is unexpected
        }
      } else {
        
        Navigator.pop(context);
        return null;  // Return null if the request fails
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
              subMessage: "No internet connection was found. Check your connection or try again",
              color: Colors.red,
              duration: 3,
            
              );
        }
      } else {
       
      }
      return null;  // Return null if an exception occurs
    }
  }
}
