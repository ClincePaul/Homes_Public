import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Login_Screen_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'dart:convert';
import 'package:homes/View/Base_Page.dart';
import 'package:http/http.dart' as http;

class LoginPageController {
  bool verifier = false;
  final HTTPService httpService = HTTPService();

  Future<void> login({
    required BuildContext context,
    required TextEditingController userIdController,
    required TextEditingController passwordController,
    required ValueNotifier<bool> loadingNotifier,
    required String currentversion,
  }) async {
    loadingNotifier.value = true;

    final String userId = userIdController.text;
    final String password = passwordController.text;  

       // final apiUrl ='${HTTPService.emrBaseURL}/flcommon/common/${HTTPService.logindatabasename}.UserLogin2';
     final apiUrl ='${HTTPService.emrBaseURL}/flcommonlogin/common/${HTTPService.logindatabasename}.UserLogin2';
    final String urlParams = '$userId,\'$password\'';
    final String url = '$apiUrl%20$urlParams,$currentversion,${HTTPService.moduleNo}';

    try {
      final response = await http.get(Uri.parse(url));

      debugLog('Login URL: $url');
 
      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body);
        debugLog('Login response: $responseBody');

        final message = responseBody['message'];
        final userData = responseBody['data']?['userdata'];

        if (message == 'SUCCESS' && userData != null) {
          final loginStatus = userData['loginstatus'] == true;

          if (loginStatus) {
            final loginModel = await compute(_parseLoginModel, response.body);

            verifier = true;

//--------------------------------------- for printers --------------------------------------------//
            final printerList = loginModel.data?.userdata.printerarray ?? [];

            HTTPService.availablePrinters = printerList;

            if (printerList.isNotEmpty) {
              //HTTPService.defaultprinter = printerList.first.PrinterName;

              for (var p in printerList) {
                if (p.displayvalue.toLowerCase().contains('default')) {
                  HTTPService.defaultprinter = p.PrinterName;
                }
             
                // if (p.displayvalue.toLowerCase().contains('label')) {
                //   HTTPService.labelPrinter = p.PrinterName;
                // }
                // if (p.displayvalue.toLowerCase().contains('card')) {
                //   HTTPService.cardPrinter = p.PrinterName;
                // }
                // if (p.displayvalue.toLowerCase().contains('mobile')) {
                //   HTTPService.mobilePrinter = p.PrinterName;
                  
                // }
              }
            }
//--------------------------------------- for printers --------------------------------------------//

//-----------------------------------------for currentdate-------------------------------------------//

final currentDate = loginModel.data?.userdata.currentdate;
if (currentDate?.isNotEmpty ?? false) {
  CoreConsts.currentdate = currentDate!;
}
//-------------------------------------------for current date------------------------------------------//

            // Navigator.of(context).pushAndRemoveUntil(
            //   MaterialPageRoute(
            //     builder: (context) => BasePage(
            //       showinfo: true,
            //       user: loginModel,
            //       section: verifier,
            //     ),
            //   ),
            //   (route) => false,
            // );
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => BasePage(
                    showinfo: true,
                    user: loginModel,
                    section: verifier,
                  ),
                ),
                (route) => false,
              );
            });
          } else {
            // Login failed → check for version issue
            final suuser = userData['suuser'];

            if (suuser != null) {
              if (context.mounted) {
                CoreConsts().showCustomSnackBar(
                  leading: FontAwesomeIcons.arrowUpRightFromSquare,
                  context: context,
                  showCloseIcon: true,
                  borderColor: ColorConstants.brightOrange2,
                  message: "Update Available",
                  subMessage:
                      "Please update the app to continue. (v$currentversion)",
                  color: Colors.orangeAccent.shade700,
                  duration: 4,
                );
              }
            } else {
              // Wrong credentials
              if (context.mounted) {
                CoreConsts().showCustomSnackBar(
                  leading: FontAwesomeIcons.triangleExclamation,
                  context: context,
                  showCloseIcon: true,
                  borderColor: Colors.redAccent,
                  message: "Invalid Credentials",
                  subMessage: "Invalid User ID or Password. Please try again.",
                  color: Colors.red.shade400,
                  duration: 4,
                );
              }
            }
          }
        } else {
          // Unexpected format or login message
          if (context.mounted) {
            CoreConsts().showCustomSnackBar(
              leading: FontAwesomeIcons.triangleExclamation,
              context: context,
              showCloseIcon: true,
              borderColor: Colors.redAccent,
              message: "Login Error",
              subMessage: "Unexpected response from server.",
              color: Colors.red.shade400,
              duration: 4,
            );
          }
        }
      } else if (response.statusCode == 500) {
        // Server error
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.server,
            context: context,
            showCloseIcon: true,
            borderColor: Colors.redAccent,
            message: "Server Error",
            subMessage: "Internal server error. Please try again later.",
            color: Colors.red.shade400,
            duration: 3,
          );
        }
      }
    } catch (e) {
     
      if (e is SocketException) {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.wifi,
            context: context,
            showCloseIcon: true,
            borderColor: Colors.redAccent,
            message: "No Internet Connection",
            subMessage: "Please check your connection and try again.",
            color: Colors.red.shade400,
            duration: 3,
          );
        }
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: FontAwesomeIcons.server,
            context: context,
            showCloseIcon: false,
            borderColor: ColorConstants.brightOrange2,
            message: "Unable to connect.",
            subMessage: "There was an issue during login. Please try again.",
            color: Colors.deepOrange,
            duration: 3,
          );
        }
      }
    } finally {
      loadingNotifier.value = false;
    }
  }
}

LoginModel _parseLoginModel(String responseBody) {
  final Map<String, dynamic> parsed = json.decode(responseBody);
  return LoginModel.fromJson(parsed);
}


