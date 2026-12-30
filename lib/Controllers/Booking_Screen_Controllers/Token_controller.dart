// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Booking_Screen_Models/Token_Model.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class TokenController {
  final emrbaseUrl = HTTPService.emrBaseURL;

  Future<TokenModel?> fetchTokens(int consultationId, int patientId,
      String date, int code, bool showPhoneTokensInsteadOfAllTokens , 
      String tokenHistoryTokenTypeCode ,
       int hosuHospital , int hospitalCentreCode) async {
       
    String procedurename = '';
    String passingTokenHistoryTypeCode = '';
    if (showPhoneTokensInsteadOfAllTokens == true) {
      procedurename = 'flhococonsultanttokenhistorybookingV2';
    } else {
      procedurename = 'flhococonsultanttokentypewisehistoryV2';
    }

    passingTokenHistoryTypeCode = tokenHistoryTokenTypeCode.isNotEmpty ? tokenHistoryTokenTypeCode : "";
    int passingHosuHospital = hospitalCentreCode !=0 ? hospitalCentreCode : hosuHospital;
    // String tknUrl = '$emr_baseUrl/flcommon/common/$procedurename';
    String tknUrl = '$emrbaseUrl/flcommontoken/common/$procedurename';
    try {
      String changedDate =
          DateFormat('yyyy-MM-dd').format(DateTime.parse(date));
      String apiUrl =
          '$tknUrl%20$consultationId,$patientId,\'$changedDate\',\'C\',\'$passingTokenHistoryTypeCode\',\'$passingHosuHospital\'';

      debugLog('displaying All tokens url is == $apiUrl');
      final response = await http.get(
        Uri.parse(apiUrl),
      );
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
      
        TokenModel tokenResponse = TokenModel.fromJson(jsonResponse['data']);

        return tokenResponse;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

//------------------------------------------***********Dont delete below code --------------------------
  //for saving thee booking only for consultation ok use this when phone tokens becamee another screen
//------------------------------------------***********Dont delete below code --------------------------

  // Future<Map<String, dynamic>?> bookAppointment({
  //   required LoginModel user,
  //   required Token token,
  //   required Doctor doctor,
  //   required int patientId,
  //   required double totalAmount,
  //   //  required String transactionId,
  //   double? upiamount,
  //   double? cardamount,
  //   double? cashamount,
  //   double? netbankingamount,
  //   String? upitransactionid,
  //   String? upibankname,
  //   String? upiremarks,
  //   String? cardtransactionid,
  //   String? cardbankname,
  //   String? cardremarks,
  //   String? netbankingtransactionid,
  //   String? netbankingbankname,
  //   String? netbankingremarks,
  //   int? hosufinancialyear,
  //   int? sucompany,
  //   required bool showPhoneTokensInsteadOfAllTokens,
  // }) async {

  //   try {
  //     var payload = {
  //       "group": {
  //         "option": "flhopacommonbooking1",
  //         "accountdate": DateFormat('yyyy-MM-dd').format(token.accountDate!),
  //         "agerestriction": token.ageRestriction?.toInt(),
  //         "amount": token.amount?.toInt(),
  //         "availabletokens": token.availableTokens,
  //         "bookingdate": DateFormat('yyyy-MM-ddTHH:mm:ss')
  //             .format(token.bookingDate!)
  //             .toString(),
  //         "bookingnature": "P",
  //         "bookingtype": token.bookingType,
  //         "bookingtypes": token.bookingTypes,
  //         "cancelstatus": token.cancelStatus,
  //         "canceltokenno": token.cancelTokenNo?.toInt(),
  //         "creditduecash": token.creditDueCash,
  //         "duration": token.duration?.toInt(),
  //         "entryuserid": user.data!.userdata.suuser,
  //         "fullpayment": 1,
  //         "hopapatient": patientId,
  //         "hoparegistrationform": 1008,
  //         "hosuconsultant": token.hosuDoctor?.toInt(),
  //         "hosudepartment": token.hosuDepartment?.toInt(),
  //         "hosudoctor": token.hosuDoctor?.toInt(),
  //         "hosufinancialyear": hosufinancialyear?.toInt(),
  //         "hocobookingcode": token.hocobookingcode,
  //         "hosuhospital": sucompany,
  //         // "hosuhospital": token.hosuHospital?.toInt(),
  //         "hosuinvestigation": token.hosuInvestigation?.toInt(),
  //         "hosusubdepartment": token.hosuSubDepartment?.toInt(),
  //         "investigationrate": token.investigationRate?.toInt(),
  //         "mrngorevng": token.mrngOrEvng?.toInt(),
  //         "noofinvestigation": token.noOfInvestigation?.toInt(),
  //         "onlinetoken": token.onlineToken?.toInt(),
  //         "paidstatus": token.paidStatus,
  //         "patientname": token.patientName,
  //         "postponetokenno": token.postponeTokenNo?.toInt(),
  //         "remarks": "",
  //         "reportingtime": token.reportingTime,
  //         "consultationtime": token.consultationTime,
  //         "selectivetoken": token.selectiveToken?.toInt(),
  //         "subcategory": token.subcategory,
  //         "tokencolor": token.tokenColor,
  //         "tokenno": token.tokenNo,
  //         "tokenntime": token.tokenNTime?.toInt(),
  //         "totalamount": totalAmount,
  //         "weekdays": token.weekdays?.toInt(),
  //         "cashpaymentmethod": cashamount != null && cashamount > 0 ? "C" : "",
  //         // "cashtransactionno": transactionId,
  //         "cashamount": cashamount ?? 0.0,
  //         "upiamount": upiamount ?? 0.0,
  //         "netbankingamount": netbankingamount ?? 0.0,
  //         "cardamount": cardamount ?? 0.0,
  //         "upipaymentmethod": upiamount != null && upiamount > 0 ? "U" : "",
  //         "cardpaymentmethod": cardamount != null && cardamount > 0 ? "D" : "",
  //         "netbankingpaymentmethod":
  //             netbankingamount != null && netbankingamount > 0 ? "N" : "",
  //         "upitransactionid": upitransactionid ?? "",
  //         "upibankname": upibankname ?? "",
  //         "upiremarks": upiremarks ?? "",
  //         "cardtransactionid": cardtransactionid ?? "",
  //         "cardbankname": cardbankname ?? "",
  //         "cardremarks": cardremarks ?? "",
  //         "netbankingtransactionid": netbankingtransactionid ?? "",
  //         "netbankingbankname": netbankingbankname ?? "",
  //         "netbankingremarks": netbankingremarks ?? "",
  //       }
  //     };

  //     String jsonPayload = jsonEncode(payload);

 
  //     String apiUrl = "$emr_baseUrl/patientportal/RnSave";

 
  //     final response = await http.post(
  //       Uri.parse(apiUrl),
  //       headers: {
  //         'Content-Type': 'application/json',
  //       },
  //       body: jsonPayload,
  //     );

  
  //     if (response.statusCode == 200) {
  //       final jsonResponse = jsonDecode(response.body);


  //       if (jsonResponse['success'] == true &&
  //           jsonResponse['data']['message'] == 'Saved...!!! ') {
  //         int code = jsonResponse['data']['code'];

  //         String link1 =
  //             jsonResponse['data']['response']['receipt1'][0]['filelink'];
  
  //         String? link2 =
  //             (jsonResponse['data']['response']['receipt2'] as List?)
  //                         ?.isNotEmpty ==
  //                     true
  //                 ? jsonResponse['data']['response']['receipt2'][0]['filelink2']
  //                 : null;

  //         return {
  //           'data': {
  //             'code': code,
  //             'patientName': token.patientName,
  //             'tokenNo': token.tokenNo,
  //             'bookingDate': token.bookingDate,
  //             'consultationTime': token.reportingTime,
  //             'bookingfilelink': link1,
  //             'bookingfilelink2': link2
  //           }
  //         };
  //       } else {
  //         return null;
  //       }
  //     } else {

  //       return null;
  //     }
  //   } catch (e) {
  //     return null;
  //   }
  // }

//------------------------------------------***********Dont delete above code --------------------------
//------------------------------------------***********Dont delete above code --------------------------
//------------------------------------------***********Dont delete above code --------------------------

  Future<Map<String, dynamic>?> bookAppointment({
    required BuildContext context,
    required LoginModel user,
    required Token token,
    required int patientId,
    required double totalAmount,
    required int hospitalCentreCode,
  //required String transactionId,
    double? upiamount,
    double? cardamount,
    double? cashamount,
    double? netbankingamount,
    String? upitransactionid,
    String? upibankname,
    String? upiremarks,
    String? cardtransactionid,
    String? cardbankname,
    String? cardremarks,
    String? netbankingtransactionid,
    String? netbankingbankname,
    String? netbankingremarks,
    int? hosufinancialyear,
    int? sucompany,
    String? optionalRemarks,
    String? bookedByPhoneNo,
    required bool showPhoneTokensInsteadOfAllTokens,
  }) async {
    try {
      if (showPhoneTokensInsteadOfAllTokens == true) {
        showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) =>
                const Center(child: CustomProgressIndicator()));
      }
     final passingHospitalCentreCode = hospitalCentreCode == 0 ?  sucompany : hospitalCentreCode;
      var payload = {
        "group": {
          "option": showPhoneTokensInsteadOfAllTokens
              ? "flhopacommonphonebooking1V2"
              : "flhopacommonbooking1V2",
          "accountdate": DateFormat('yyyy-MM-dd').format(token.accountDate!),
          "agerestriction": token.ageRestriction?.toInt(),
          "amount": token.amount?.toInt(),
          "availabletokens": token.availableTokens,
          "bookingdate": DateFormat('yyyy-MM-ddTHH:mm:ss')
              .format(token.bookingDate!)
              .toString(),
          "bookingnature": "P",
          "bookingtype": token.bookingType,
          "bookingtypes": token.bookingTypes,
          "cancelstatus": token.cancelStatus,
          "canceltokenno": token.cancelTokenNo?.toInt(),
          "creditduecash": token.creditDueCash,
          "duration": token.duration?.toInt(),
          "entryuserid": user.data!.userdata.suuser,
          "fullpayment": 1,
          "hopapatient": patientId,
          "hoparegistrationform": 1008,
          "hosuconsultant": token.hosuDoctor?.toInt(),
          "hosudepartment": token.hosuDepartment?.toInt(),
          "hosudoctor": token.hosuDoctor?.toInt(),
          "hosufinancialyear": hosufinancialyear?.toInt(),
          "hocobookingcode": token.hocobookingcode,
          "hosuhospital": sucompany,
          "hospitalcentre":passingHospitalCentreCode,
          // "hosuhospital": token.hosuHospital?.toInt(),
          "hosuinvestigation": token.hosuInvestigation?.toInt(),
          "hosusubdepartment": token.hosuSubDepartment?.toInt(),
          "investigationrate": token.investigationRate?.toInt(),
          "mrngorevng": token.mrngOrEvng?.toInt(),
          "noofinvestigation": token.noOfInvestigation?.toInt(),
          "onlinetoken": token.onlineToken?.toInt(),
          "paidstatus": token.paidStatus,
          "patientname": token.patientName,
          "postponetokenno": token.postponeTokenNo?.toInt(),
          "remarks": optionalRemarks,
          "bookedby":bookedByPhoneNo,
          "reportingtime": token.reportingTime,
          "consultationtime": token.consultationTime,
          "selectivetoken": token.selectiveToken?.toInt(),
          "subcategory": token.subcategory,
          "tokencolor": token.tokenColor,
          "tokenno": token.tokenNo,
          "tokenntime": token.tokenNTime?.toInt(),
          "totalamount": totalAmount,
          "weekdays": token.weekdays?.toInt(),
          "resgistartioninvestigation":token.resgistartioninvestigation,
          "cashpaymentmethod": cashamount != null && cashamount > 0 ? "C" : "",
          // "cashtransactionno": transactionId,
          "cashamount": cashamount ?? 0.0,
          "upiamount": upiamount ?? 0.0,
          "netbankingamount": netbankingamount ?? 0.0,
          "cardamount": cardamount ?? 0.0,
          "upipaymentmethod": upiamount != null && upiamount > 0 ? "U" : "",
          "cardpaymentmethod": cardamount != null && cardamount > 0 ? "D" : "",
          "netbankingpaymentmethod": netbankingamount != null && netbankingamount > 0 ? "N" : "",
          "upitransactionid": upitransactionid ?? "",
          "upibankname": upibankname ?? "",
          "upiremarks": upiremarks ?? "",
          "cardtransactionid": cardtransactionid ?? "",
          "cardbankname": cardbankname ?? "",
          "cardremarks": cardremarks ?? "",
          "netbankingtransactionid": netbankingtransactionid ?? "",
          "netbankingbankname": netbankingbankname ?? "",
          "netbankingremarks": netbankingremarks ?? "",
        }
      };

      String jsonPayload = jsonEncode(payload);

      debugLog('booking save json format sending datas are  == ${jsonEncode(jsonPayload)}');
      String apiUrl = "$emrbaseUrl/patientportal/RnSave";

      debugLog('Booking save url is  ==  $apiUrl');
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonPayload,
      );

      if (showPhoneTokensInsteadOfAllTokens == true) {
        //for phone booking --------------------
        if (response.statusCode == 200) {
          final jsonResponse = jsonDecode(response.body);

          Navigator.pop(context);

          if (jsonResponse['success'] == true &&
              jsonResponse['data']['message'] == 'Saved...!!! ') {
            return jsonResponse;
          } else {
            Navigator.pop(context);
            return null;
          }
        } else {
          Navigator.pop(context);

          return null;
        }
      } //nd of phone booking

      else {
        //for normal booking --------------------------------------
        if (response.statusCode == 200) {
          final jsonResponse = jsonDecode(response.body);

           debugLog('Booking save jsonresponse is  == $jsonResponse');

          if (jsonResponse['success'] == true &&
              jsonResponse['data']['message'] == 'Saved...!!! ') {
            int code = jsonResponse['data']['code'];

            String link1 = jsonResponse['data']['response']['receipt1'][0]['filelink'];

            String? link2 = (jsonResponse['data']['response']['receipt2']
                            as List?)
                        ?.isNotEmpty ==
                    true
                ? jsonResponse['data']['response']['receipt2'][0]['filelink2']
                : null;
            return {
              'data': {
                'code': code,
                'patientName': token.patientName,
                'tokenNo': token.tokenNo,
                'bookingDate': token.bookingDate,
                'consultationTime': token.reportingTime,
                'bookingfilelink': link1,
                'bookingfilelink2': link2
              }
            };
          } else {
            return null;
          }
        } else {
          return null;
        }
      }
    } catch (e) {
      return null;
    }
  }

//callreceiptprintapi function is used for showing the pdf view after booking----------------------------------------------

  Future<Uint8List> callReceiptPrintAPI(String firstpdfbookingfilelink) async {
    try {
      String url = firstpdfbookingfilelink;

      final response = await http.get(Uri.parse(url));

      // Check if the response is successful
      if (response.statusCode == 200) {
        return response.bodyBytes; // Return the URL as the PDF content.
      } else {
        throw Exception('Failed to load PDF');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

//---------------------------------------------------------------------------------------------------------------------

//for calling second pdf----------------------------------------------------------------------------------------------

  Future<Uint8List> callReceiptPrintSecondAPI(
      BuildContext context, String secondpdflink) async {
    try {
      String url = secondpdflink;

      // Make the GET request
      final response = await http.get(Uri.parse(url));

      // Check if the response is successful
      if (response.statusCode == 200) {
        return response.bodyBytes; // Return the PDF file content.
      } else {
        throw Exception('Failed to load PDF');
      }
    } catch (e) {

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
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.pin_drop,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightOrange2,
            message: "Save Failed ",
            subMessage:
                'Some error occur during consultation. please try again',
            color: Colors.deepOrange,
            duration: 3,
          );
        }
      }
      rethrow;
    }
  }

//----------------------------------------------------------------------------------------------------------------

  Future<bool> confirmAppointment({
    required LoginModel user,
    required Token token,
    required int patientId,
    required int hosufinancialyear,
    required int sucompany,
    required BuildContext context,
    required int hospitalCentreCode,
  }) async {
    try {
       final passingHospitalCentreCode = hospitalCentreCode == 0 ?  sucompany : hospitalCentreCode;
      var payload = {
        "group": {
          "option": "flconfirmbooking1",
          "accountdate": DateFormat('yyyy-MM-dd').format(token.accountDate!),
          "agerestriction": token.ageRestriction?.toInt(),
          "amount": token.amount?.toInt(),
          "availabletokens": token.availableTokens,
          "bookingdate": DateFormat('yyyy-MM-ddTHH:mm:ss')
              .format(token.bookingDate!)
              .toString(),
          "bookingnature": "P",
          "bookingtype": token.bookingType,
          "bookingtypes": token.bookingTypes,
          "cancelstatus": token.cancelStatus,
          "canceltokenno": token.cancelTokenNo?.toInt(),
          "creditduecash": token.creditDueCash,
          "duration": token.duration?.toInt(),
          "entryuserid": user.data!.userdata.suuser,
          "fullpayment": 1,
          "hopapatient": patientId,
          "hoparegistrationform": 1008,
          "hosuconsultant": token.hosuDoctor?.toInt(),
          "hosudepartment": token.hosuDepartment?.toInt(),
          "hosudoctor": token.hosuDoctor?.toInt(),
          "hosufinancialyear": hosufinancialyear,
          "hosuhospital": sucompany,
          "hospitalcentre":passingHospitalCentreCode,
          // "hosuhospital": token.hosuHospital?.toInt(),
          "hosuinvestigation": token.hosuInvestigation?.toInt(),
          "hosusubdepartment": token.hosuSubDepartment?.toInt(),
          "investigationrate": token.investigationRate?.toInt(),
          "mrngorevng": token.mrngOrEvng?.toInt(),
          "noofinvestigation": token.noOfInvestigation?.toInt(),
          "onlinetoken": token.onlineToken?.toInt(),
          "paidstatus": token.paidStatus,
          "patientname": token.patientName,
          "postponetokenno": token.postponeTokenNo?.toInt(),
          "remarks": "",
          "reportingtime": token.reportingTime,
          "selectivetoken": token.selectiveToken?.toInt(),
          "subcategory": token.subcategory,
          "tokencolor": token.tokenColor,
          "tokenno": token.tokenNo,
          "tokenntime": token.tokenNTime?.toInt(),
          "consultationtime": token.consultationTime?.toString(),
          "totalamount": token.totalAmount?.toInt(),
          "weekdays": token.weekdays?.toInt(),
          "hocobookingcode": token.hocobookingcode,
        }
      };

      String jsonPayload = jsonEncode(payload);
  
      String apiUrl = "$emrbaseUrl/patientportal/RnSave";

      debugLog('booking saving api url is  == $apiUrl');
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonPayload,
      );
     
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
      
        if (jsonResponse['success'] == true &&
            jsonResponse['data']['message'] == 'Saved...!!! ') {
          return true;
        } else {
          return false;
        }
      } else {
        return false;
      }
    } catch (e) {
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
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.pin_drop,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightOrange2,
            message: "Save Failed ",
            subMessage: 'Some error occur during consultation.please try again',
            color: Colors.deepOrange,
            duration: 3,
          );
        }
      }
      rethrow;
    }
  }
}
