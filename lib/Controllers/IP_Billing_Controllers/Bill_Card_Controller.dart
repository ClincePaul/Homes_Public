import 'dart:convert';  // Import for encoding and decoding JSON data
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';

import 'package:homes/Models/IP_Billing_Models/IP_Patient_Card_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/OPIP_Common_Jasper_Model.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;  // Import for making HTTP requests
import 'package:flutter/foundation.dart';  // Import for using `compute` function
import 'package:intl/intl.dart';  // Import for date formatting

class BillCardController {
  
   final String _baseUrl = '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flhopapreviousbilldetials';
 
 
  /// [selectedChoiceChip] A string representing the selected date range (e.g., 'Today', 'Last Week').
  /// [selectedTabName] A string representing the name of the tab to filter data.
  /// [patient] An instance of [InpatientCardModel] containing patient details.
  /// 
  /// Returns a [List<BillCardModel>] containing the bill cards if the request is successful,
  /// or throws an [Exception] if the request fails or an error occurs.
  Future<List<BillCardModel>> fetchBillCards({
    required String selectedChoiceChip,
    required String selectedTabName,
    required InpatientCardModel patient,
    required BuildContext context,
     String? startdate,
    String? enddate,
  }) async {
    try {
    
      // Get the tab name parameter
      final tabNameParam = _getTabNameParam(selectedTabName);
      
      // Get the date range based on the choice chip
      final dateRange = _getDateRange(selectedChoiceChip);
      
       final effectiveStartDate =
          startdate != null ? '\'$startdate\'' : dateRange.startDate;
      final effectiveEndDate =
          enddate != null ? '\'$enddate\'' : dateRange.endDate;

      // Construct the API URL with query parameters
      final url = Uri.parse('$_baseUrl%20${patient.patientcode},$tabNameParam,$effectiveStartDate,$effectiveEndDate ');
      
      debugLog('IP billing Bill card controller ====  ${url.toString()}');
      
      // Make a GET request to the API endpoint
      final response = await http.get(url);

      // Check if the request was successful
      if (response.statusCode == 200) {
        // Parse the JSON response
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        
        // Use `compute` to parse large JSON data in a separate isolate
        return compute(parseBillCards, json.encode(jsonResponse));
      } else {
        // Throw an exception if the request failed
        throw Exception('Failed to load data');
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
        
      }
      // Throw an exception with a descriptive error message
      throw Exception('Failed to fetch bill cards: $e');
    }
  }


  /// [tabName] The name of the tab.
  /// 
  /// Returns an [int] representing the tab name parameter. Returns 0 if the tab name is not found.
  int _getTabNameParam(String tabName) {
    // Map of tab names to their corresponding parameter values
    const tabMap = {
      'Appointment': 1,
      'Registration': 2,
      'Outpatient': 3,
      'Due': 4,
      'Advance': 5,
      'Refund': 6,
      'Requisition': 7,
      'Pharmacy': 8,
      'Receipt': 9,
      'Payment': 10,
      'Consolidation': 11,
      'IP Consultation':14,
    };

    // Return the parameter value for the provided tab name, or 0 if not found
    return tabMap[tabName] ?? 0;
  }


  /// [choiceChip] The selected date range option (e.g., 'Today', 'Last Week').
  /// 
  /// Returns an instance of [_DateRange] containing the start and end dates formatted as strings.
  _DateRange _getDateRange(String choiceChip) {
    final now = DateTime.parse(CoreConsts.currentdate);
    final formatter = DateFormat('yyyy-MM-dd');

    late String startDate;
    late String endDate;

  
    switch (choiceChip) {
      case 'Today':
        startDate = formatter.format(now);
        endDate = formatter.format(now);
        break;
      case 'Yesterday':
        final yesterday = now.subtract(const Duration(days: 1));
        startDate = formatter.format(yesterday);
        endDate = formatter.format(yesterday);
        break;
      case 'Last Week':
        final lastWeek = now.subtract(const Duration(days: 7));
        startDate = formatter.format(lastWeek);
        endDate = formatter.format(now);
        break;
      case 'Last Month':
        final lastMonth = DateTime(now.year, now.month - 1, now.day);
        startDate = formatter.format(lastMonth);
        endDate = formatter.format(now);
        break;
      case 'All Time':
        startDate = 'NULL';
        endDate = 'NULL';
        break;
      default:
        startDate = formatter.format(now);
        endDate = formatter.format(now);
        break;
    }

    // Format dates with single quotes for SQL queries if not 'NULL'
    if (startDate != 'NULL') {
      startDate = '\'$startDate\'';
      endDate = '\'$endDate\'';
    }

    return _DateRange(startDate, endDate);
  }

  /// Parses the JSON data into a list of [BillCardModel] objects.
  ///
  /// [jsonString] The JSON data as a string.
  /// 
  /// Returns a [List<BillCardModel>] created from the JSON data.
  List<BillCardModel> parseBillCards(String jsonString) {
    final List<dynamic> jsonData = json.decode(jsonString)['data']['data'];
    return jsonData.map((json) => BillCardModel.fromJson(json)).toList();
  }
}

/// A helper class for representing a date range.
class _DateRange {
  final String startDate;
  final String endDate;

  _DateRange(this.startDate, this.endDate);
}
