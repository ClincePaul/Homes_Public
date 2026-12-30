import 'dart:convert';
import 'dart:io';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Model.dart';
import 'package:homes/Models/AdvanceSearch_Models/AdvanceSearch_Result_Model.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SearchedController {
  final List<TextEditingController> firstDataController;
  final List<TextEditingController> dateController;
  final List<TextEditingController> lastDataController;
  final List<TextEditingController> betweenDateController;
  final List<String> selectedOperators;
  final List<SearchItem> searchItems;
  final int searchKey;

  SearchedController({
    required this.firstDataController,
    required this.dateController,
    required this.lastDataController,
    required this.betweenDateController,
    required this.selectedOperators,
    required this.searchKey,
    required this.searchItems, // SearchItems list to match with search labels
  });

  Future<dynamic> saveDataToServer(BuildContext context) async {
    // Collect data from controllers
    List<Map<String, dynamic>> searchData = [];
    Map<String, int> operatorMap = {
      "Exact": 1,
      "Like": 2,
      "Middle": 3,
      "Last": 4,
      "Less Than": 5,
      "Greater Than": 7,
      "Less Than or Equal to": 8,
      "Greater Than or Equal to": 9,
      "Between": 6,
    };
    Map<String, String> stringOperatorMap = {
      "Male": "M",
      "Female": "F",
    };

    for (int i = 0; i < firstDataController.length; i++) {
      var searchItem = searchItems[i];
      dynamic operator;
      // Variables to hold data for searchvalue
      String firstValue = firstDataController[i].text;
      String dateValue =
          dateController[i].text; // Assuming this is the date controller value
      //  String operator = selectedOperators[i] ?? 'Exact'; // Default to 'Exact'
      // int operator = operatorMap[selectedOperators] ?? 1;
      String selectedOperator = selectedOperators[i];

      String formatDate(String date) {
        try {
          DateTime parsedDate = DateFormat('dd/MM/yyyy').parse(date);
          return DateFormat('yyyy/M/d')
              .format(parsedDate); // Format to yyyy/M/d
        } catch (e) {
          return date; // Return original if invalid format
        }
      }

      // Format the date values
      String formattedDateValue = formatDate(dateValue);
      String formattedBetweenDateValue =
          formatDate(betweenDateController[i].text);

      if (stringOperatorMap.containsKey(selectedOperator)) {
        operator = stringOperatorMap[selectedOperator];
      } else {
        operator = operatorMap[selectedOperator] ?? 2; // Default to 1 (Exact)
      }

      String finalValue = lastDataController[i].text;

      // Initialize the searchvalue map
      Map<String, dynamic> searchValue = {};

      // Assign values based on the search type
      if (searchItem.searchtype == 'number') {
        searchValue = {
          "firstValue": firstValue,
          "operator": operator,
          "secondValue": finalValue,
        };
      } else if (searchItem.searchtype == 'date') {
        searchValue = {
          // "firstValue": dateController[i].text,
          "firstValue": formattedDateValue,
          "operator": operator,
          // "secondValue": betweenDateController[i].text,
          "secondValue": formattedBetweenDateValue,
        };
      } else if (searchItem.searchtype == 'select') {
        // Check the value of firstValue and assign accordingly
        String finalFirstValue;
        if (firstValue == 'Male') {
          finalFirstValue = 'M';
        } else if (firstValue == 'Female') {
          finalFirstValue = 'F';
        } else {
          finalFirstValue = ''; // For any other value, pass "O"
        }

        searchValue = {
          "firstValue": finalFirstValue,
          "operator": operator,
        };
      } else if (searchItem.searchtype == 'text') {
        searchValue = {
          "firstValue": firstValue,
          "operator": operator,
        };
      } else if (searchItem.searchtype == 'mobile') {
        searchValue = {
          "firstValue": firstValue,
          "operator": operator,
        };
      }

// Check if either firstValue or dateValue is not empty
      bool isSelected = firstValue.isNotEmpty || dateValue.isNotEmpty;

      // Add the item data
      searchData.add({
        "searchlabel": searchItem.searchlabel,
        "searchvalue": searchValue,
        "searchicon": searchItem.searchicon,
        "searchtype": searchItem.searchtype,
        "searchoperators": {}, // Empty, as per your structure
        "selected": isSelected,
      });
    }

    // Prepare the request body
    Map<String, dynamic> requestBody = {
      // "success": true,
      // "httpstatus": 200,
      // "message": "SUCCESS",
      "groups": {
        "procedurename": "rnsusearchdetail",
        "search": searchData,
        "searchkey": searchKey
      },
    };

    try {
      final url = '${HTTPService.emrBaseURL}/emrsaveresponse/RnResponse';

      debugLog('Advance search Screen save link is  ==== ==== ==== ====  === $url');

      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(requestBody),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
          debugLog('Advance search Screen save data  ==== ==== ==== ====  === $jsonResponse');
        final List<dynamic> jsonData = jsonResponse['data']['response']['cardcontent'] ?? [];
        return jsonData.map((json) => SearchCardModel.fromJson(json)).toList();
      } else {
        debugLog(
            'Advance search Screen Failed to save data: ${response.statusCode}');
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
      } else {
        CoreConsts().showCustomSnackBar(
          leading: FontAwesomeIcons.exclamation,
          context: context,
          showCloseIcon: true,
          borderColor: ColorConstants.brightRed,
          message: "Sorry",
          subMessage:
              "Advanced search is currently down. Please try again later",
          color: ColorConstants.brightRed,
          duration: 3,
        );
      }
    }
  }
}
