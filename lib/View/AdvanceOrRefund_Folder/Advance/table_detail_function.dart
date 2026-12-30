import 'package:flutter/material.dart';
import 'package:homes/utils/date_converters/Date_Converter.dart';

List<Map<String, dynamic>> buildTableDetails({
  required List<TextEditingController> tabledateControllers,
  required List<TextEditingController> tableamountControllers,
  required List<TextEditingController> tableRemarksController
}) {
  List<Map<String, dynamic>> details = [];

  for (int i = 0; i < tabledateControllers.length; i++) {
    final date = tabledateControllers[i].text.trim();
    final amount = tableamountControllers.length > i
        ? tableamountControllers[i].text.trim()
        : '';
    final remarks = tableRemarksController.length > i
        ? tableRemarksController[i].text.trim()
        : '';

    // Optional: Skip completely empty rows
    if (date.isEmpty && amount.isEmpty && remarks.isEmpty) {
      continue;
    }

    details.add({
      "date": convertDDMMYYYYToISO(date),
      "amount": amount,
      "remarks": remarks,
    });
  }

  return details;
}