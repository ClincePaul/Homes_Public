import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:homes/Global_Widgets/CircularProgressindicators/Square_Shape_Bubble.dart';
import 'package:homes/Global_Widgets/debug_Print.dart';
import 'package:homes/Models/Registration_Screen_Models/blood_group_model.dart';
import 'package:homes/Services/Http_Service.dart' show HTTPService;
import 'package:http/http.dart' as http;
Future<List<BloodGroup>> fetchBloodGroups(BuildContext context) async {
  final url =
      "${HTTPService.emrBaseURL}/flcommon/common/flladropdownbloodgroup";

  try {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          const Center(child: CustomProgressIndicator()),
    );

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);

      List<dynamic> list = body['data']['data'];

      return list
          .map((item) => BloodGroup.fromJson(item))
          .toList();
    } else {
      throw Exception("Failed to load blood groups");
    }
  } catch (e) {
    debugLog("Blood group error: $e");
    return [];
  } finally {
    if (context.mounted) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }
}