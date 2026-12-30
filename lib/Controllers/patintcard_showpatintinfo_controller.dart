import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/Models/Patient_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

Future<Uint8List?> sendPatientToJasper({
  required BuildContext context,
  required Patient patient,
  required LoginModel user,
  required bool circularprogressindicator,
}) async {
  final String apiUrl =
      // '${HTTPService().jasperbaseurl}/pp-jasper/jrcommonpreport/jrhoparegistrationform/0/PatientRegForm';
      '${HTTPService.jasperbaseurl}/jremrtoken/jrdynamiccriteriareport/jrhoparegistrationform/0/PatientRegFormHomes';

  debugLog('patint details url is  == $apiUrl');
  // 🔧 Build the group data map
  final Map<String, dynamic> groupData = {
    "firstname": patient.firstname,
    "lastname": patient.lastname,
    "hopapatient": patient.hopapatient,
    "hoparegistrationform": patient.hoparegistrationform,
    "dateofbirth": patient.dateofbirth,
    "patientid": patient.patientid,
    "mobilenumber": patient.mobilenumber,
    "landphone": patient.landphone,
    "housename": patient.housename,
    "houseno": patient.houseno,
    "pin": patient.pin,
    "street": patient.street,
    "postoffice": patient.postoffice,
    "country": "",
    "district": patient.district,
    "state": patient.state,
    "hrsuqualification": "",
    "nominee": "",
    "relation": "",
    "aadharno": patient.aadharno,
    "bloodgroup": patient.bloodgroup,
    "foreginpatient": patient.foreginpatient,
    "email": patient.email,
    "srfno": "",
    "passportno": patient.passportno,
    "abhaid": patient.abhaid,
    "uhid": "",
    "whatsappno": patient.whatsappno,
    "mcrregistrationno": patient.mcrregistrationno,
    "gender": patient.gender,
    "editflag": patient.editflag,
    "districtname": patient.districtname,
    "statename": patient.statename,
    "countryname": patient.countryname,
    "verified": "",
    "entryuserid": user.data?.userdata.suuser,
    "remarks": patient.remarks,
    "allergies": patient.allergies,

    //---------newly added here --- ----------------------//
    "religion": patient.religion,
    "individualstatus": patient.individualstatus,
    "occupation": patient.occupation,
    "insurance": patient.insurance,
    "panchayat": patient.panchayat,
    "ward": patient.ward,
    "fatherhusband": patient.fatherOrHusbandcontroller,
    "fatherhusbandname": patient.fathOrHusNamecontroller,
    "parishname": patient.parishController,

    'rationcard': patient.rationcard ?? '',
    'pancardno' : patient.panCardno ?? '',
    //'cardtypename' : patient.cardtypecontroller,
    'cardtype': patient.cardTypeDataValue ?? '',
    'membername': patient.membernameController ?? '',
    'anualincome': patient.anualincome ?? 0,
    'availability': patient.availability ?? '',
    'headoffamily': patient.headoffamily ?? '',
  };

  // ✅ Conditionally add imageurl only if it's non-null and non-empty
  if (patient.imageurl != null && patient.imageurl!.trim().isNotEmpty) {
    String imageurl =
        "http://localhost:${HTTPService.portforimagesaving}/file/filedownload/patientprofile/${patient.imageurl!.trim()}";
    // groupData["imageurl"] = patient.imageurl!.trim();
    groupData["imageurl"] = imageurl;
  }

  final userData = {
    "group": groupData,
  };

  debugLog('Sending JSON: ${jsonEncode(userData)}');

  try {
    if (circularprogressindicator == true) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CustomProgressIndicator()),
      );
    }

    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(userData),
    );

    if (circularprogressindicator == true && context.mounted) {
      Navigator.pop(context);
    }

    if (response.statusCode == 200) {
      return response.bodyBytes;
    } else {
      CoreConsts().showCustomSnackBar(
        context: context,
        message: "Failed to generate PDF",
        color: ColorConstants.errorColor,
      );
      return null;
    }
  } catch (e) {
    if (circularprogressindicator == true && context.mounted) {
      Navigator.pop(context);
    }

    if (e is SocketException) {
      CoreConsts().showCustomSnackBar(
        context: context,
        message: "Network Error",
        subMessage: "No internet connection",
        color: Colors.red,
      );
    } else {
      CoreConsts().showCustomSnackBar(
        context: context,
        message: "Unexpected Error",
        color: Colors.deepOrange,
      );
    }

    return null;
  }
}






// blow is just  a dummy tst priting documnt not in our apps so remove it if it is not needed----

// import 'dart:convert';
// import 'dart:io';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
// import 'package:homes/Models/Login_Screen_Model.dart';
// import 'package:homes/Models/Patient_Model.dart';
// import 'package:homes/constants/color_consts.dart';
// import 'package:homes/Global_Widgets/notifications/core_consts.dart';
// import 'package:homes/Services/Http_Service.dart' show HTTPService;
// import 'package:http/http.dart' as http;

// Future<Uint8List?> sendPatientToJasper({
//   required BuildContext context,
//   required Patient patient,
//   required LoginModel user,
//   required bool circularprogressindicator,
// }) async {
//   // Build URL with query parameters
//   final String apiUrl = 'http://api.amalaplus.org:9090/hisjasper/jrcommonbreport/Jrsalaryheadprocesscatergory(0,3,%272025-10-21%27,%272025-10-21%27,2)/0/jrsalaryheadprocesscatergory';
      

//   try {
//     if (circularprogressindicator) {
//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (context) => Center(child: CustomProgressIndicator()),
//       );
//     }

//     final response = await http.get(Uri.parse(apiUrl));

//     if (circularprogressindicator && context.mounted) {
//       Navigator.pop(context);
//     }

//     if (response.statusCode == 200) {
//       return response.bodyBytes;
//     } else {
//       CoreConsts().showCustomSnackBar(
//         context: context,
//         message: "Failed to fetch report",
//         color: ColorConstants.errorColor,
//       );
//       return null;
//     }
//   } catch (e) {
//     if (circularprogressindicator && context.mounted) {
//       Navigator.pop(context);
//     }

//     if (e is SocketException) {
//       CoreConsts().showCustomSnackBar(
//         context: context,
//         message: "Network Error",
//         subMessage: "No internet connection",
//         color: Colors.red,
//       );
//     } else {
//       CoreConsts().showCustomSnackBar(
//         context: context,
//         message: "Unexpected Error",
//         color: Colors.deepOrange,
//       );
//     }

//     return null;
//   }
// }

