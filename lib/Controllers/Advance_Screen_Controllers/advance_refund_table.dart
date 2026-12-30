import 'dart:convert';
import 'package:flutter/rendering.dart';
import 'package:homes/Models/Advance_Models/adv_ref_table_model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;


class AdvanceRefundTableController{
  Future<AdvRefTableModel?> fetchAdvRefTableData(int hopapatient) async {
    final apiUrl = '${HTTPService.emrBaseURL}/fladmisssioncommon/common/fladvancepatientdetails%20$hopapatient'; // Replace with your API URL
  debugPrint('advance refund table url is  == $apiUrl');
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final responseBody = json.decode(response.body);
        return AdvRefTableModel.fromJson(responseBody);
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      return null;
    }
  }
}