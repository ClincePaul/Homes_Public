// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:homes/Global_Widgets/Dialogue_Boxes/Error_DialogueBox.dart';
// import 'package:homes/Models/Patient_Card_Model.dart';
// import 'package:homes/Models/Patient_Model.dart';
// import 'package:homes/Services/Http_Service.dart';
// import 'package:http/http.dart' as http;

// class PatientController {
//   final baseUrl = HTTPService().emrBaseURL;

//   Future<List<PatientCardModel>> fetchPatients(
//       {required String searchValue}) async {
//     try {
//       String phoneNumber = '0';
//       String patientId = '0';
//       String constParameter = "176";

//       // Determine if searchValue is a phoneNumber or patientId based on length
//       if (searchValue.length == 10 && int.tryParse(searchValue) != null) {
//         phoneNumber = searchValue;
//       } else {
//         patientId = searchValue;
//       }

//       // Construct the API URL directly
//       String paUrl = '$baseUrl/flcommon/common/fllapatients';
//       String apiUrl =
//           '$paUrl%20$phoneNumber,$patientId,$constParameter';
//       final response = await http.get(
//         Uri.parse(apiUrl),
//       );

//       if (response.statusCode == 200) {
//         final jsonData = json.decode(response.body);
//         // Extract datalist from the JSON response
//         final dataList = jsonData['data']['datalist'] as List<dynamic>;

//         // Map each item in datalist to a PatientCardModel object using PatientCardModel.fromJson constructor
//         List<PatientCardModel> patients = dataList.map((json) {
//           return PatientCardModel.fromJson(json);
//         }).toList();

//         return patients;
//       } else {
//         // If the server responds with an error
//         throw Exception('Failed to load patients: ${response.statusCode}');
//       }
//     } catch (e) {
//       // Handle different types of exceptions and provide appropriate feedback
//       if (e is http.ClientException) {
//         throw Exception(
//             'Failed to connect to the server. Please check your internet connection.');
//       } else if (e is FormatException || e is TypeError) {
//         throw Exception("no patient found");
//       } else {
//         throw Exception("no patient found");
//       }
//     }
//   }

//   Future<Patient> fetchEditpatientData(
//       int patientId, String phoneNumber, BuildContext context) async {
//     final AnimationController _controller = AnimationController(
//       duration: const Duration(milliseconds: 600),
//       vsync: Navigator.of(context),
//     );

//     try {
//       String apiUrl =
//           '$baseUrl/flcommon/common/flregistrationpatientdetail%20\'$phoneNumber\',$patientId';
//       final response = await http.get(Uri.parse(apiUrl));

//       if (response.statusCode == 200) {
//         Map<String, dynamic> json = jsonDecode(response.body);

//         List<dynamic> data = json['data']['data'];
//         if (json.isNotEmpty) {
//           Patient patient = Patient.fromJson(data[0]);
//           return patient; // Return the fetched patient data
//         } else {
//           throw Exception('No patient data found');
//         }

//       }
//        else {
//         _controller.forward();
//         // Show error dialog if status code is not 200
//         showDialog(
//           context: context,
//           barrierDismissible: false, // Prevent closing by tapping outside
//           builder: (context) {
//             return ErrorDialogWidget(
//               title: 'Whoops !!',
//               message: 'Failed to load patient data. Please try again later.',
//               imagePath: HTTPService.noresultfound, // Optional error image
//               animationController: _controller,
//               buttonText: 'Retry',
//               showSecondButton: false,
//               buttonTexttwo: 'Yes',
//             );
//           },
//         );
//         throw Exception('Failed to load patient data');
//       }
//     } catch (e) {

//       // Show error dialog in case of an exception
//       if (e is SocketException) {
//         _controller.forward();

//         showDialog(
//             context: context,
//             barrierDismissible: false, // Prevent closing by tapping outside
//             builder: (context) {
//               return ErrorDialogWidget(
//                   title: 'Whoops !!',
//                   message:
//                       'No internet connection was found. Check your connection or try again.',
//                   imagePath: HTTPService.networkerror,
//                   animationController: _controller,
//                   buttonText: 'Retry',
//                   showSecondButton: false);
//             });
//       } else {
//         _controller.forward();

//         showDialog(
//             context: context,
//             barrierDismissible: false, // Prevent closing by tapping outside
//             builder: (context) {
//               return ErrorDialogWidget(
//                 title: 'Sorry !!',
//                 message:
//                     'Incorrect username or password. Please check and try again.',
//                 imagePath: HTTPService.noresultfound,
//                 animationController: _controller,
//                 buttonText: 'Retry',
//                 showSecondButton: false,
//               );
//             });
//       }
//       rethrow; // Optionally rethrow the error if you want to handle it later
//     }
//   }
// }

//below code uses mounted before using build context -------------------------------------------------------//

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Patient_Card_Model.dart';
import 'package:homes/Models/Patient_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;

class PatientController {
  Future<List<PatientCardModel>> fetchPatients({
    required String searchValue,
    required BuildContext context,
     bool? forAyurveda = false,
  }) async {
    final baseUrl = HTTPService.emrBaseURL;
    try {
      String phoneNumber = '0';
      String patientId = '0';
      String constParameter = "176";

      // Determine if searchValue is a phoneNumber or patientId based on length
      if (searchValue.length == 10 && int.tryParse(searchValue) != null) {
        // phoneNumber = searchValue;
        phoneNumber = '0';
      } else {
        patientId = searchValue;
      }
      // Construct the API URL directly

      // String paUrl = '$baseUrl/flcommon/common/fllapatients';
      String paUrl = '$baseUrl/flcommonsearch/common/fllapatientsV3';
      String apiUrl = '$paUrl%20$phoneNumber,$patientId,$constParameter';

      debugLog('Registration screen -----------  : $apiUrl');
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final dataList = jsonData['data']['datalist'] as List<dynamic>;
        // Map each item in datalist to a PatientCardModel object using PatientCardModel.fromJson constructor
        List<PatientCardModel> patients = dataList.map((json) {
          return PatientCardModel.fromJson(json);
        }).toList();
        return patients;
      } else {
        // If the server responds with an error
        throw Exception('Failed to load patients: ${response.statusCode}');
      }
    } catch (e) {
      if (e is SocketException) {
        if (context.mounted) {
          // Navigate to another screen directly
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    const ConnectionLost()), // Replace with your desired screen
          );
        }
      } else if (e is FormatException || e is TypeError) {
        throw Exception("no patient found");
      } else {
        throw Exception("no patient found");
      }
      return [];
    }
  }

  Future<Patient> fetchEditpatientData(
      int hopapatient, String phoneNumber, BuildContext context) async {
    final baseUrl = HTTPService.emrBaseURL;
    try {
      String apiUrl =
          //'$baseUrl/flcommon/common/flregistrationpatientdetail%20\'$phoneNumber\',$patientId';
          '$baseUrl/flcommon/common/flhomrpatientregistration2%20\'$phoneNumber\',$hopapatient';

      debugLog('Registration screen edit details patient search url is  : $apiUrl');
      
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        Map<String, dynamic> json = jsonDecode(response.body);

        List<dynamic> data = json['data']['data'];

        if (json.isNotEmpty) {
          if (context.mounted) {
            CoreConsts().showCustomSnackBar(
              leading: FontAwesomeIcons.circleCheck,
              context: context,
              message: 'Success',
              borderColor: ColorConstants.successColor,
              subMessage: "Successfully acquired patient data",
              color: ColorConstants.successColor,
            );
          }

          Patient patient = Patient.fromJson(data[0]);

          return patient; // Return the fetched patient data
        } else {
          throw Exception('No patient data found');
        }
      } else {
        // Handle error response
        throw Exception('Failed to load patient data');
      }
    } catch (e) {
      // Use mounted to check if the widget is still in the widget tree
      if (e is SocketException) {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.wifi_off,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Network error",
            subMessage: "No internet connection. Please check and try again.",
            color: Colors.red,
            duration: 3,
          );
        }
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightRed,
            message: "Patient data not found !!",
            subMessage: "Invalid phone number or password",
            color: Colors.red,
            duration: 3,
          );
        }
      }
      rethrow; // Optionally rethrow the error if you want to handle it later
    }
  }
}
