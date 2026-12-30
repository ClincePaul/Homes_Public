import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Global_Widgets/notifications/core_consts.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class DoctorsDetailsController {
  // Method to fetch the Jasper report and return the PDF data as a memory stream
  Future<Uint8List?> fetchtokenlistPdfReport(
      int consultant, BuildContext context) async {
    final url =
        '${HTTPService.emrBaseURL}/jremr/jrcommonreport/jrhosuconsultanttokenreport(0,$consultant)/0/consulttoken';

    try {
      debugLog('booking screens  DoctorsDetails screen Token list Controller url is == $url');

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        // Return the PDF as byte data
        return response.bodyBytes;
      } else {
        // Handle error if the status code is not 200
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<Uint8List?> fetchbiikedpatientReport(
      int consultant, int year, int month, BuildContext context) async {
    final url =
        //  'http://122.15.161.229:9192/jremrtoken/jrcommonbreport/jrhocobookingtokenreport($consultant,$year,$month)/0/forbookingtoken';
        '${HTTPService.emrBaseURL}/jremrtoken/jrcommonbreport/jrhocobookingtokenreport($consultant,$year,$month)/0/forbookingtoken';

    try {
      showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => const Center(child: CustomProgressIndicator()));

      debugLog('DoctorsDetailsController bookedpatieents list url is == $url');
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        Navigator.of(context).pop();
        // Return the PDF as byte data
        return response.bodyBytes;
      } else {
        Navigator.of(context).pop();
        // Handle error if the status code is not 200
        return null;
      }
    } catch (e) {
      Navigator.of(context).pop();
      return null;
    }
  }
}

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
      endDate = formatter.format(now);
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

class _DateRange {
  final String startDate;
  final String endDate;

  _DateRange(this.startDate, this.endDate);
}

Future<Uint8List?> fetchpostponedetailsreport(
  BuildContext context,
  String selectedChoiceChip,
  int formatetype,
  String Datetype,
  int patientid,
  int tokenno,
  int consultant,
  int Users,
  String tokentype,
  int Clinicalunit, {
  String? startdate,
  String? enddate,
}) async {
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

  final dateRange = _getDateRange(selectedChoiceChip);

  final effectiveStartDate = formattedStartDate ?? dateRange.startDate;
  final effectiveEndDate = formattedEndDate ?? dateRange.endDate;

  final url =
      '${HTTPService.emrBaseURL}/jremrtoken/jrcommonbreport/jrpostponetokenreport('
      '$effectiveStartDate,' // Dynamic start date
      '$effectiveEndDate,' // Dynamic end date
      '$formatetype,'
      "'$tokentype',"
      '$consultant,'
      '$tokenno,'
      '$patientid,'
      '$Users,'
      '$Clinicalunit'
      ')/0/PostPonedTokenSummary';

  try {
     debugLog('Postpone Details Report URL == $url');
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CustomProgressIndicator()));

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      Navigator.of(context).pop();
      return response.bodyBytes;
    } else {
      Navigator.of(context).pop();
      return null;
    }
  } catch (e) {
    Navigator.of(context).pop();
    return null;
  }
}
