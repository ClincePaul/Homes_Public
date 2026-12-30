import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/OP_BillScreen_Models/OPIP_Common_Jasper_Model.dart';
import 'package:homes/Models/OP_BillScreen_Models/Patient_Bill_Card_Model.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:homes/View/connectionlost_Screen.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

class BillCardController {
  final String _baseUrl =
      '${HTTPService.emrBaseURL}/fladmisssioncommon/common/flhopapreviousbilldetials';

  Future<List<BillCardModel>> fetchBillCards({
    required String selectedChoiceChip,
    required String selectedTabName, //hr
    required PatientBillingCardModel patient,
    required BuildContext context,
    String? startdate,
    String? enddate,
  }) async {
    try {
      final tabNameParam = _getTabNameParam(selectedTabName);
      final dateRange = _getDateRange(selectedChoiceChip);

      final formatterInput = DateFormat('dd/MM/yyyy');
      final formatterOutput = DateFormat('yyyy-MM-dd');

      String? formattedStartDate;
      String? formattedEndDate;

      if (startdate != null && startdate.isNotEmpty) {
        final parsedStart = formatterInput.parse(startdate);
        formattedStartDate = "'${formatterOutput.format(parsedStart)}'";
      }
      if (enddate != null && enddate.isNotEmpty) {
        final parsedEnd = formatterInput.parse(enddate);
        formattedEndDate = "'${formatterOutput.format(parsedEnd)}'";
      }

      final effectiveStartDate = formattedStartDate ?? dateRange.startDate;
      final effectiveEndDate = formattedEndDate ?? dateRange.endDate;

      final url = Uri.parse(
          '$_baseUrl%20${patient.hoPaPatient},$tabNameParam,$effectiveStartDate,$effectiveEndDate ');

      debugLog('OP billing bill card controller url is  === ${url.toString()}');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        // Parse the JSON data
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        return compute(parseBillCards,
            json.encode(jsonResponse)); // Use `compute` for large data
      } else {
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
      } else {}
      throw Exception('Failed to fetch bill cards: $e');
    }
  }

  // Helper function to get the tab name parameter
  int _getTabNameParam(String tabName) {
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
      'IP Consultation':14
    };

    return tabMap[tabName] ?? 0; // Return 0 if tab name is not found
  }

  // Helper function to get the date range based on the choice chip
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

    if (startDate != 'NULL') {
      startDate = '\'$startDate\'';
      endDate = '\'$endDate\'';
    }

    return _DateRange(startDate, endDate);
  }

  // Helper function to parse the JSON data
  List<BillCardModel> parseBillCards(String jsonString) {
    final List<dynamic> jsonData = json.decode(jsonString)['data']['data'];
    return jsonData.map((json) => BillCardModel.fromJson(json)).toList();
  }
}

// Helper class for date range
class _DateRange {
  final String startDate;
  final String endDate;

  _DateRange(this.startDate, this.endDate);
}
