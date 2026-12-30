
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;

class DoctorFullListController {
  Future<Uint8List?> fetchDoctorFullListPdf(
    BuildContext context,
    int hosuconsultant,
    int clincialunit,
     String fromdate,
     String todate,
  ) async {
   
    // Encode the URL properly to handle spaces and special characters
    //  final String rawUrl = "${HTTPService.emrBaseURL}/jrcommon/jrcommonreport/jrconsultanttokensreport ${hosuconsultant},${clincialunit},'${fromdate}','${todate}'/0/AvailableBookingToken";
    // final String rawUrl = "${HTTPService.emrBaseURL}/jremr/jrcommonreport/jrhosuconsultanttokenreport(${hosuconsultant},${clincialunit},%27${fromdate}%27,%27${todate}%27)/0/AvailableBookingToken";
 
  final String rawUrl =
    "${HTTPService.emrBaseURL}/jremr/jrcommonreport/jrhosuconsultanttokenreport("
    "$hosuconsultant,$clincialunit,'$fromdate','$todate')/0/AvailableBookingToken";

    
    
    final Uri url = Uri.parse(Uri.encodeFull(rawUrl));
  
    debugLog('doctor full list url is  == $rawUrl');
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        throw Exception('Failed to load PDF. Status code: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}

