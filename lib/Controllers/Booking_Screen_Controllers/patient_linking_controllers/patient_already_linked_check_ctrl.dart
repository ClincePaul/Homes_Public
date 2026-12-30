// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
// import 'package:homes/Global_Widgets/debug_Print.dart';
// import 'package:homes/Global_Widgets/notifications/core_consts.dart';
// import 'package:homes/Models/Patient_Card_Model.dart';
// import 'package:homes/Services/Http_Service.dart' show HTTPService;
// import 'package:homes/constants/color_consts.dart';
// import 'package:http/http.dart' as http;

// class PatientAlreadyLinkedCheckCtrl {
//   Future<List<PatientCardModel>> fetchLinkedDetails(
//     BuildContext context,
//     int patientId,
//     int hosuHospital,
//   ) async {
//     final String apiUrl =
//         '${HTTPService.jasperbaseurl}/flcommon/common/flpatientlinkcheck $patientId,$hosuHospital';

//     debugLog('patient already linked check url == $apiUrl');

//     try {
//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (_) => const Center(
//           child: CustomProgressIndicator(),
//         ),
//       );

//       final response = await http.get(Uri.parse(apiUrl));

//       if (response.statusCode == 200) {
//         final jsonData = jsonDecode(response.body);
//         final dataList = jsonData['data']?['datalist'];
//         // datalist is null
//         if (dataList == null) {
//           return [];
//         }
//         // datalist is empty
//         if (dataList is List && dataList.isEmpty) {
//           return [];
//         }
//         return (dataList as List)
//             .map((e) => PatientCardModel.fromJson(
//                   Map<String, dynamic>.from(e),
//                 ))
//             .toList();
//       } else {
//         if (context.mounted) {
//           CoreConsts().showCustomSnackBar(
//             leading: FontAwesomeIcons.arrowUpRightFromSquare,
//             context: context,
//             showCloseIcon: true,
//             borderColor: ColorConstants.brightOrange2,
//             message: "Failed To Fetch Data",
//             subMessage:"Unable to check patient link status Please try again later.",
//             color: Colors.orangeAccent.shade700,
//             duration: 3,
//           );
//         }
//       }
//       return [];
//     } catch (e) {
//       debugLog('Patient link check error : $e');
//       return [];
//     } finally {
//       if (Navigator.canPop(context)) {
//         Navigator.pop(context);
//       }
//     }
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/constants/color_consts.dart';
import 'package:http/http.dart' as http;

class PatientAlreadyLinkedCheckCtrl {
  Future<List<PatientCardModel>?> fetchLinkedDetails(
    BuildContext context,
    int patientId,
    int hosuHospital,
  ) async {
    final String apiUrl =
        '${HTTPService.emrBaseURL}/flcommon/common/flpatientlinkcheck $patientId,$hosuHospital';

    debugLog('patient already linked check url == $apiUrl');

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(
          child: CustomProgressIndicator(),
        ),
      );

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        final dataList = jsonData['data']?['datalist'];

        // API success but no linked patients
        if (dataList == null) {
          return [];
        }

        if (dataList is List && dataList.isEmpty) {
          return [];
        }

        // API success with linked patient data
        return (dataList as List)
            .map(
              (e) => PatientCardModel.fromJson(
                Map<String, dynamic>.from(e),
              ),
            )
            .toList();
      } else {
        // API failed (500, 404, etc.)
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.circleExclamation,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightOrange2,
            message: "Failed To Fetch Data",
            subMessage:
                "Unable to check patient link status. Please try again later.",
            color: Colors.orangeAccent.shade700,
            duration: 3,
          );
        }

        return null;
      }
    } catch (e) {
      debugLog('Patient link check error : $e');

      if (context.mounted) {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.circleExclamation,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Something went wrong",
          subMessage:
              "Unable to check patient link status. Please try again later.",
          color: Colors.red,
          duration: 3,
        );
      }

      return null;
    } finally {
      if (context.mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    }
  }
}
