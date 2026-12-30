import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class PlaceController {
  Future<List<Map<String, dynamic>>> fetchOptions(
      int apiParameter, BuildContext context) async {
    // Initialize the animation controller

    final url = Uri.parse(
        '${HTTPService.emrBaseURL}/flcommon/common/flplacedropdown%20$apiParameter');

    try {
      debugLog(
          'Registration Screen country , state , district controllers url is : $url');
      final response = await http.get(url);
    
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final List<dynamic> optionsData = jsonData['data']['data'];

        return List<Map<String, dynamic>>.from(optionsData);
      } else {
        if (context.mounted) {
          CoreConsts().showCustomSnackBar(
            leading: Icons.location_off,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightOrange2,
            message: "Location not found !! ",
            subMessage: 'Location could not be loaded. Please try again.',
            color: Colors.deepOrange,
            duration: 3,
          );
        }
        throw Exception('Failed to load options');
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
            leading: Icons.location_off,
            context: context,
            showCloseIcon: true,
            borderColor: ColorConstants.brightOrange2,
            message: "Location not found !! ",
            subMessage: 'Location could not be loaded. Please try again.',
            color: Colors.deepOrange,
            duration: 3,
          );
        }
      }

      rethrow; // Optionally rethrow the error if you want to handle it later
    }
  }
}
