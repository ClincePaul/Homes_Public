import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Registration_Screen_Models/Registration_Screen_Pincode_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;
import 'dart:convert';

class AddressController {
  // Function to fetch address details using the pincode
  Future<Address> getAddress(String pincode, BuildContext context) async {
    final url = '${HTTPService.emrBaseURL}/flpdf/pincode/$pincode';
    try {
      debugLog('Registration screen pincode controller url is  === $url');
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        // Parse the response body
        Map<String, dynamic> data = json.decode(response.body);
       
        var responseData = data['data'];

        // Check if the response data is empty or contains a "No records found" message
        if (responseData == null ||
            (responseData is List && responseData.isEmpty)) {
          // If the data is null or empty, show the error dialog
          if (context.mounted) {
            CoreConsts().showCustomSnackBar(
              leading: FontAwesomeIcons.exclamation,
              context: context,
              showCloseIcon: true,
              borderColor: ColorConstants.brightRed,
              message: "Whoops",
              subMessage: "No data found. Please try again later.",
              color: ColorConstants.brightRed,
              duration: 3,
            );
          }
          return Future.error('No data found');
        }

        // If data is not empty, check the first item for the "No records found" message
        var firstItem = responseData[0];
        if (firstItem['Message'] == "No records found") {
          if (context.mounted) {
            CoreConsts().showCustomSnackBar(
              leading: Icons.pin_drop,
              context: context,
              showCloseIcon: true,
              borderColor: ColorConstants.brightOrange2,
              message: "Invalid pincode ",
              subMessage:
                  'No datas found for this pincode "$pincode". Kindly try again.',
              color: Colors.deepOrange,
              duration: 3,
            );
          }
          return Future.error('No data found');
        } else {
          // If there is valid data, proceed with the Address model
          return Address.fromJson(data);
        }
      } else {
        // If status code is not 200, show a different error dialog
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.pin_drop,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightOrange2,
            message: "Invalid pincode",
            subMessage:
                'No datas found for this pincode "$pincode". Kindly try again.',
            color: Colors.deepOrange,
            duration: 3,
          );
        }
        return Future.error('Failed to load address');
      }
    } catch (e) {
      // If there's an exception (e.g., no internet connection), show a different error dialog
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
            message: "Invalid pincode ",
            subMessage:
                'No datas found for this pincode "$pincode". Kindly try again.',
            color: Colors.deepOrange,
            duration: 3,
          );
        }
      }
      rethrow; // Optionally rethrow the error if you want to handle it later
    }
  }
}
